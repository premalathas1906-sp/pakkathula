-- Supabase Hyperlocal Marketplace Schema Initialization

-- 1. Profiles table linked to auth.users
create table public.profiles (
  id uuid references auth.users on delete cascade primary key,
  role text not null check (role in ('customer', 'vendor', 'delivery')),
  name text not null,
  phone text,
  area text not null,
  pincode text not null
);

-- 2. Products Catalog table managed by merchants
create table public.products (
  id uuid default gen_random_uuid() primary key,
  vendor_id uuid references public.profiles(id) on delete cascade not null,
  name text not null,
  price numeric not null check (price >= 0),
  stock integer not null check (stock >= 0),
  category text not null,
  area text not null,
  image_url text
);

-- 3. Orders tracking table
create table public.orders (
  id uuid default gen_random_uuid() primary key,
  customer_id uuid references public.profiles(id) on delete cascade not null,
  vendor_id uuid references public.profiles(id) on delete cascade not null,
  delivery_person_id uuid references public.profiles(id) on delete set null,
  status text not null check (status in ('placed', 'accepted', 'preparing', 'ready_for_pickup', 'out_for_delivery', 'delivered', 'cancelled')),
  total numeric not null check (total >= 0),
  delivery_address text not null,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- 4. Order line items records
create table public.order_items (
  id uuid default gen_random_uuid() primary key,
  order_id uuid references public.orders(id) on delete cascade not null,
  product_id uuid references public.products(id) on delete cascade not null,
  quantity integer not null check (quantity > 0),
  price_at_purchase numeric not null check (price_at_purchase >= 0)
);

-- Enable Row Level Security
alter table public.profiles enable row level security;
alter table public.products enable row level security;
alter table public.orders enable row level security;
alter table public.order_items enable row level security;

-- Policies for PROFILES
create policy "Anyone can read profiles" on public.profiles
  for select using (true);

create policy "Users can modify their own profile details" on public.profiles
  for all using (auth.uid() = id);

-- Policies for PRODUCTS
create policy "Anyone can read active product catalog" on public.products
  for select using (true);

create policy "Vendors can manage their own products" on public.products
  for all using (vendor_id = auth.uid());

-- Policies for ORDERS
create policy "Customers can read their own order sheets" on public.orders
  for select using (customer_id = auth.uid());

create policy "Vendors can view assigned orders" on public.orders
  for select using (vendor_id = auth.uid());

create policy "Delivery partners can view assigned orders" on public.orders
  for select using (delivery_person_id = auth.uid());

create policy "Customers can place orders" on public.orders
  for insert with check (customer_id = auth.uid());

create policy "Authorized roles can update order status metrics" on public.orders
  for update using (
    customer_id = auth.uid() or 
    vendor_id = auth.uid() or 
    delivery_person_id = auth.uid()
  );

-- Policies for ORDER_ITEMS
create policy "Authorized parties can view order line details" on public.order_items
  for select using (
    exists (
      select 1 from public.orders 
      where orders.id = order_items.order_id and (
        orders.customer_id = auth.uid() or
        orders.vendor_id = auth.uid() or
        orders.delivery_person_id = auth.uid()
      )
    )
  );

create policy "Customers can insert order lines" on public.order_items
  for insert with check (
    exists (
      select 1 from public.orders
      where orders.id = order_items.order_id and orders.customer_id = auth.uid()
    )
  );

-- Enable Realtime replication
begin;
  drop publication if exists supabase_realtime;
  create publication supabase_realtime;
commit;

alter publication supabase_realtime add table public.products, public.orders;

-- 5. Atomic Checkout Transaction Database Function
create or replace function public.process_checkout(
  p_customer_id uuid,
  p_vendor_id uuid,
  p_total numeric,
  p_delivery_address text,
  p_items jsonb
) returns uuid as $$
declare
  v_order_id uuid;
  v_item jsonb;
  v_prod_id uuid;
  v_qty integer;
  v_stock integer;
  v_name text;
  v_price numeric;
begin
  -- Insert Order Row
  insert into public.orders (customer_id, vendor_id, status, total, delivery_address)
  values (p_customer_id, p_vendor_id, 'placed', p_total, p_delivery_address)
  returning id into v_order_id;

  -- Process and validate each item
  for v_item in select * from jsonb_array_elements(p_items) loop
    v_prod_id := (v_item->>'product_id')::uuid;
    v_qty := (v_item->>'quantity')::integer;

    -- Lock product row and inspect stock
    select name, stock, price into v_name, v_stock, v_price 
    from public.products 
    where id = v_prod_id 
    for update;

    if not found then
      raise exception 'Product % not found in database catalog.', v_prod_id;
    end if;

    if v_stock < v_qty then
      raise exception 'Item % is out of stock (Requested: %, Available: %).', v_name, v_qty, v_stock;
    end if;

    -- Decrement inventory level
    update public.products 
    set stock = stock - v_qty 
    where id = v_prod_id;

    -- Insert Order Line Item record
    insert into public.order_items (order_id, product_id, quantity, price_at_purchase)
    values (v_order_id, v_prod_id, v_qty, v_price);
  end loop;

  return v_order_id;
end;
$$ language plpgsql security definer;

