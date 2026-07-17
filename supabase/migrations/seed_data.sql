-- Pakkathula Built-in Seed Data
-- Note: Run this script in your Supabase SQL Editor to seed the database with mock profiles, products, and order histories.

-- 1. Create Mock Auth Users (using Supabase Auth schema)
insert into auth.users (id, email, encrypted_password, email_confirmed_at, raw_app_meta_data, raw_user_meta_data, created_at, updated_at, role, aud)
values 
  ('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'vendor@pakkathula.com', crypt('password123', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{"name":"Metro Grocery Store"}', now(), now(), 'authenticated', 'authenticated'),
  ('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380b22', 'courier@pakkathula.com', crypt('password123', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{"name":"Raju Courier"}', now(), now(), 'authenticated', 'authenticated'),
  ('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380c33', 'customer@pakkathula.com', crypt('password123', gen_salt('bf')), now(), '{"provider":"email","providers":["email"]}', '{"name":"Alex Johnson"}', now(), now(), 'authenticated', 'authenticated')
on conflict (id) do nothing;

-- 2. Populate Public Profiles
insert into public.profiles (id, role, name, phone, area, pincode)
values
  ('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'vendor', 'Metro Grocery Store', '+1 (555) 765-4321', 'Metro Center', '600001'),
  ('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380b22', 'delivery', 'Raju Courier', '+1 (555) 654-0987', 'Metro Center', '600001'),
  ('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380c33', 'customer', 'Alex Johnson', '+1 (555) 321-4321', 'Metro Center', '600001')
on conflict (id) do nothing;

-- 3. Populate Products with accurate images
insert into public.products (id, vendor_id, name, price, stock, category, area, image_url)
values
  (
    '00000000-0000-0000-0000-000000000001',
    'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11',
    'Organic Honeycrisp Apples (1kg)',
    4.99,
    25,
    'Grocery',
    'Metro Center',
    'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=600&auto=format&fit=crop&q=80'
  ),
  (
    '00000000-0000-0000-0000-000000000002',
    'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11',
    'Fresh Spinach Bunch',
    1.99,
    2, -- Low stock trigger
    'Grocery',
    'Metro Center',
    'https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=600&auto=format&fit=crop&q=80'
  ),
  (
    '00000000-0000-0000-0000-000000000003',
    'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11',
    'Whole Milk Organic (1L)',
    3.49,
    0, -- Out of stock trigger
    'Dairy',
    'Metro Center',
    'https://images.unsplash.com/photo-1550583724-b2692b85b150?w=600&auto=format&fit=crop&q=80'
  ),
  (
    '00000000-0000-0000-0000-000000000004',
    'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11',
    'Sourdough Country Loaf',
    5.50,
    15,
    'Bakery',
    'Metro Center',
    'https://images.unsplash.com/photo-1549931319-a545dcf3bc73?w=600&auto=format&fit=crop&q=80'
  ),
  (
    '00000000-0000-0000-0000-000000000005',
    'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11',
    'Chocolate Croissant (Pack of 2)',
    4.25,
    3, -- Low stock trigger
    'Bakery',
    'Metro Center',
    'https://images.unsplash.com/photo-1549778399-f94fd24d68fd?w=600&auto=format&fit=crop&q=80'
  ),
  (
    '00000000-0000-0000-0000-000000000006',
    'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11',
    'Multivitamin Formula (90 Tablets)',
    12.99,
    18,
    'Pharmacy',
    'Metro Center',
    'https://images.unsplash.com/photo-1584017911766-d451b3d0e843?w=600&auto=format&fit=crop&q=80'
  )
on conflict (id) do nothing;

-- 4. Populate Mock Orders and Histories
insert into public.orders (id, customer_id, vendor_id, delivery_person_id, status, total, delivery_address, created_at)
values
  (
    '11111111-1111-1111-1111-111111111111',
    'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380c33',
    'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11',
    null,
    'placed',
    11.97,
    '883 Skyline Parkway, Metro Center',
    now() - interval '1 hour'
  ),
  (
    '22222222-2222-2222-2222-222222222222',
    'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380c33',
    'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11',
    'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380b22',
    'delivered',
    5.50,
    '742 Evergreen Terrace, Metro Center',
    now() - interval '1 day'
  )
on conflict (id) do nothing;

-- 5. Populate Mock Order Items
insert into public.order_items (order_id, product_id, quantity, price_at_purchase)
values
  ('11111111-1111-1111-1111-111111111111', '00000000-0000-0000-0000-000000000001', 2, 4.99),
  ('11111111-1111-1111-1111-111111111111', '00000000-0000-0000-0000-000000000002', 1, 1.99),
  ('22222222-2222-2222-2222-222222222222', '00000000-0000-0000-0000-000000000004', 1, 5.50)
on conflict (id) do nothing;
