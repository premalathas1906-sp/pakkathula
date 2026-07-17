export interface Product {
  id: string;
  name: string;
  price: number;
  category: string;
  image: string;
  stock: number;
  shopId: string;
  description: string;
}

export interface Shop {
  id: string;
  name: string;
  neighborhood: string;
  rating: number;
  category: string;
}

export interface Customer {
  id: string;
  name: string;
  phone: string;
  address: string;
  neighborhood: string;
}

export interface Order {
  id: string;
  customerId: string;
  customerName: string;
  customerPhone: string;
  customerAddress: string;
  shopId: string;
  shopName: string;
  shopPhone: string;
  items: {
    productId: string;
    productName: string;
    quantity: number;
    price: number;
  }[];
  total: number;
  status: 'placed' | 'accepted' | 'preparing' | 'ready' | 'picked_up' | 'out_for_delivery' | 'delivered';
  deliveryPartnerId?: string;
  deliveryPartnerName?: string;
  createdAt: string;
}

export interface DeliveryPartner {
  id: string;
  name: string;
  phone: string;
  neighborhoods: string[];
  active: boolean;
}

export const SHOPS: Shop[] = [
  { id: 'shop-1', name: 'Greenleaf Organic Grocery', neighborhood: 'Sunset Heights', rating: 4.8, category: 'Grocery' },
  { id: 'shop-2', name: 'Downtown Bakers & Cafe', neighborhood: 'Metro Center', rating: 4.7, category: 'Bakery' },
  { id: 'shop-3', name: 'Pet Care Essentials', neighborhood: 'Sunset Heights', rating: 4.5, category: 'Pet Supply' },
  { id: 'shop-4', name: 'PharmaPlus Local Pharmacy', neighborhood: 'Oak Ridge', rating: 4.9, category: 'Pharmacy' },
];

export const PRODUCTS: Product[] = [
  // Shop 1 - Grocery
  {
    id: 'prod-1',
    name: 'Organic Honeycrisp Apples (1kg)',
    price: 4.99,
    category: 'Fruits',
    image: 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=400&auto=format&fit=crop&q=60',
    stock: 25,
    shopId: 'shop-1',
    description: 'Crisp, sweet, and locally harvested organic apples.',
  },
  {
    id: 'prod-2',
    name: 'Fresh Spinach Bunch',
    price: 1.99,
    category: 'Vegetables',
    image: 'https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=400&auto=format&fit=crop&q=60',
    stock: 2, // Low stock
    shopId: 'shop-1',
    description: 'Fresh organic green spinach leaves, washed and ready to cook.',
  },
  {
    id: 'prod-3',
    name: 'Whole Milk Organic (1L)',
    price: 3.49,
    category: 'Dairy',
    image: 'https://images.unsplash.com/photo-1550583724-b2692b85b150?w=400&auto=format&fit=crop&q=60',
    stock: 0, // Out of stock
    shopId: 'shop-1',
    description: 'Nutritious pasteurized organic whole milk from local pasture raised cows.',
  },

  // Shop 2 - Bakery
  {
    id: 'prod-4',
    name: 'Sourdough Country Loaf',
    price: 5.50,
    category: 'Bread',
    image: 'https://images.unsplash.com/photo-1549931319-a545dcf3bc73?w=400&auto=format&fit=crop&q=60',
    stock: 12,
    shopId: 'shop-2',
    description: 'Freshly baked naturally leavened signature sourdough bread.',
  },
  {
    id: 'prod-5',
    name: 'Chocolate Croissant (Pack of 2)',
    price: 4.25,
    category: 'Pastry',
    image: 'https://images.unsplash.com/photo-1549778399-f94fd24d68fd?w=400&auto=format&fit=crop&q=60',
    stock: 3, // Low stock
    shopId: 'shop-2',
    description: 'Flaky butter croissant stuffed with rich Belgian chocolate.',
  },

  // Shop 3 - Pet Care
  {
    id: 'prod-6',
    name: 'Premium Salmon Cat Kibble (2kg)',
    price: 18.99,
    category: 'Pet Food',
    image: 'https://images.unsplash.com/photo-1589722244358-f0ed22f1725b?w=400&auto=format&fit=crop&q=60',
    stock: 8,
    shopId: 'shop-3',
    description: 'High protein grain free salmon formula recipe for adult indoor cats.',
  },
  {
    id: 'prod-7',
    name: 'Natural Sisal Cat Scratcher',
    price: 14.50,
    category: 'Toys & Scratchers',
    image: 'https://images.unsplash.com/photo-1545249390-6bdfa286032f?w=400&auto=format&fit=crop&q=60',
    stock: 0, // Out of stock
    shopId: 'shop-3',
    description: 'Durable natural sisal scratching post wrapped with interactive teaser mouse.',
  },

  // Shop 4 - Pharmacy
  {
    id: 'prod-8',
    name: 'Multivitamin Formula (90 Tablets)',
    price: 12.99,
    category: 'Vitamins',
    image: 'https://images.unsplash.com/photo-1584017911766-d451b3d0e843?w=400&auto=format&fit=crop&q=60',
    stock: 15,
    shopId: 'shop-4',
    description: 'Essential vitamins, minerals, and antioxidants daily health blend.',
  },
];

export const NEIGHBORHOODS = ['Sunset Heights', 'Metro Center', 'Oak Ridge'];

export const CUSTOMER_PROFILE: Customer = {
  id: 'cust-1',
  name: 'Alex Johnson',
  phone: '+1 (555) 321-4321',
  address: '742 Evergreen Terrace, Sunset Heights',
  neighborhood: 'Sunset Heights',
};

export const MOCK_ORDERS: Order[] = [
  {
    id: 'order-101',
    customerId: 'cust-1',
    customerName: 'Alex Johnson',
    customerPhone: '+1 (555) 321-4321',
    customerAddress: '742 Evergreen Terrace, Sunset Heights',
    shopId: 'shop-1',
    shopName: 'Greenleaf Organic Grocery',
    shopPhone: '+1 (555) 890-1234',
    items: [
      { productId: 'prod-1', productName: 'Organic Honeycrisp Apples (1kg)', quantity: 2, price: 4.99 },
      { productId: 'prod-2', productName: 'Fresh Spinach Bunch', quantity: 1, price: 1.99 },
    ],
    total: 11.97,
    status: 'preparing',
    createdAt: '2026-07-17T09:30:00Z',
  },
  {
    id: 'order-102',
    customerId: 'cust-1',
    customerName: 'Alex Johnson',
    customerPhone: '+1 (555) 321-4321',
    customerAddress: '742 Evergreen Terrace, Sunset Heights',
    shopId: 'shop-2',
    shopName: 'Downtown Bakers & Cafe',
    shopPhone: '+1 (555) 765-4321',
    items: [
      { productId: 'prod-4', productName: 'Sourdough Country Loaf', quantity: 1, price: 5.50 },
    ],
    total: 5.50,
    status: 'delivered',
    deliveryPartnerId: 'del-1',
    deliveryPartnerName: 'Jordan Martinez',
    createdAt: '2026-07-16T15:10:00Z',
  },
  {
    id: 'order-103',
    customerId: 'cust-2',
    customerName: 'Sarah Jenkins',
    customerPhone: '+1 (555) 234-5678',
    customerAddress: '883 Skyline Parkway, Sunset Heights',
    shopId: 'shop-1',
    shopName: 'Greenleaf Organic Grocery',
    shopPhone: '+1 (555) 890-1234',
    items: [
      { productId: 'prod-1', productName: 'Organic Honeycrisp Apples (1kg)', quantity: 3, price: 4.99 },
    ],
    total: 14.97,
    status: 'placed',
    createdAt: '2026-07-17T11:00:00Z',
  },
];

export const DELIVERY_PARTNERS: DeliveryPartner[] = [
  {
    id: 'del-1',
    name: 'Jordan Martinez',
    phone: '+1 (555) 456-7890',
    neighborhoods: ['Sunset Heights', 'Metro Center'],
    active: true,
  },
  {
    id: 'del-2',
    name: 'Emily Chen',
    phone: '+1 (555) 654-0987',
    neighborhoods: ['Oak Ridge', 'Metro Center'],
    active: true,
  },
];
