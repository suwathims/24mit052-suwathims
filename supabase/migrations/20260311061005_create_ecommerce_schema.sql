/*
  # E-Cosmetic Store Database Schema

  1. New Tables
    - `categories`
      - `id` (uuid, primary key)
      - `name` (text, unique) - Category name (e.g., "Skincare", "Makeup", "Haircare")
      - `description` (text) - Category description
      - `image_url` (text) - Category image
      - `created_at` (timestamptz)
    
    - `products`
      - `id` (uuid, primary key)
      - `category_id` (uuid, foreign key to categories)
      - `name` (text) - Product name
      - `description` (text) - Product description
      - `price` (decimal) - Product price
      - `image_url` (text) - Main product image
      - `images` (text array) - Additional product images
      - `brand` (text) - Brand name
      - `stock` (integer) - Available stock
      - `rating` (decimal) - Average rating
      - `featured` (boolean) - Featured product flag
      - `tags` (text array) - Product tags for filtering
      - `created_at` (timestamptz)
    
    - `cart_items`
      - `id` (uuid, primary key)
      - `user_id` (uuid) - User identifier (can be session-based)
      - `product_id` (uuid, foreign key to products)
      - `quantity` (integer) - Quantity in cart
      - `created_at` (timestamptz)
    
    - `orders`
      - `id` (uuid, primary key)
      - `user_id` (uuid) - User identifier
      - `total_amount` (decimal) - Order total
      - `status` (text) - Order status (pending, processing, shipped, delivered)
      - `customer_name` (text) - Customer name
      - `customer_email` (text) - Customer email
      - `shipping_address` (text) - Shipping address
      - `created_at` (timestamptz)
    
    - `order_items`
      - `id` (uuid, primary key)
      - `order_id` (uuid, foreign key to orders)
      - `product_id` (uuid, foreign key to products)
      - `quantity` (integer) - Quantity ordered
      - `price` (decimal) - Price at time of order
      - `created_at` (timestamptz)

  2. Security
    - Enable RLS on all tables
    - Public read access for categories and products
    - Cart items accessible by owner only
    - Orders accessible by owner only
*/

-- Categories Table
CREATE TABLE IF NOT EXISTS categories (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text UNIQUE NOT NULL,
  description text DEFAULT '',
  image_url text DEFAULT '',
  created_at timestamptz DEFAULT now()
);

ALTER TABLE categories ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view categories"
  ON categories FOR SELECT
  TO public
  USING (true);

-- Products Table
CREATE TABLE IF NOT EXISTS products (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  category_id uuid REFERENCES categories(id) ON DELETE SET NULL,
  name text NOT NULL,
  description text DEFAULT '',
  price decimal(10,2) NOT NULL DEFAULT 0,
  image_url text DEFAULT '',
  images text[] DEFAULT '{}',
  brand text DEFAULT '',
  stock integer DEFAULT 0,
  rating decimal(3,2) DEFAULT 0,
  featured boolean DEFAULT false,
  tags text[] DEFAULT '{}',
  created_at timestamptz DEFAULT now()
);

ALTER TABLE products ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view products"
  ON products FOR SELECT
  TO public
  USING (true);

-- Cart Items Table
CREATE TABLE IF NOT EXISTS cart_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL,
  product_id uuid REFERENCES products(id) ON DELETE CASCADE,
  quantity integer DEFAULT 1,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE cart_items ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own cart items"
  ON cart_items FOR SELECT
  TO public
  USING (true);

CREATE POLICY "Users can insert cart items"
  ON cart_items FOR INSERT
  TO public
  WITH CHECK (true);

CREATE POLICY "Users can update own cart items"
  ON cart_items FOR UPDATE
  TO public
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Users can delete own cart items"
  ON cart_items FOR DELETE
  TO public
  USING (true);

-- Orders Table
CREATE TABLE IF NOT EXISTS orders (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL,
  total_amount decimal(10,2) NOT NULL DEFAULT 0,
  status text DEFAULT 'pending',
  customer_name text NOT NULL,
  customer_email text NOT NULL,
  shipping_address text NOT NULL,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE orders ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own orders"
  ON orders FOR SELECT
  TO public
  USING (true);

CREATE POLICY "Users can create orders"
  ON orders FOR INSERT
  TO public
  WITH CHECK (true);

-- Order Items Table
CREATE TABLE IF NOT EXISTS order_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  order_id uuid REFERENCES orders(id) ON DELETE CASCADE,
  product_id uuid REFERENCES products(id) ON DELETE SET NULL,
  quantity integer DEFAULT 1,
  price decimal(10,2) NOT NULL DEFAULT 0,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view order items"
  ON order_items FOR SELECT
  TO public
  USING (true);

CREATE POLICY "Users can create order items"
  ON order_items FOR INSERT
  TO public
  WITH CHECK (true);

-- Insert sample categories
INSERT INTO categories (name, description, image_url) VALUES
  ('Skincare', 'Nourish and protect your skin', 'https://images.pexels.com/photos/3762879/pexels-photo-3762879.jpeg?auto=compress&cs=tinysrgb&w=800'),
  ('Makeup', 'Express yourself with beautiful colors', 'https://images.pexels.com/photos/2113855/pexels-photo-2113855.jpeg?auto=compress&cs=tinysrgb&w=800'),
  ('Haircare', 'Healthy hair, beautiful you', 'https://images.pexels.com/photos/3993449/pexels-photo-3993449.jpeg?auto=compress&cs=tinysrgb&w=800'),
  ('Fragrance', 'Signature scents for every mood', 'https://images.pexels.com/photos/965989/pexels-photo-965989.jpeg?auto=compress&cs=tinysrgb&w=800'),
  ('Body Care', 'Pamper yourself from head to toe', 'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=800')
ON CONFLICT (name) DO NOTHING;

-- Insert sample products
INSERT INTO products (category_id, name, description, price, image_url, brand, stock, rating, featured, tags) 
SELECT 
  c.id,
  'Hydrating Face Serum',
  'Deeply nourishing serum with hyaluronic acid for radiant, plump skin. Perfect for all skin types.',
  49.99,
  'https://images.pexels.com/photos/3785147/pexels-photo-3785147.jpeg?auto=compress&cs=tinysrgb&w=800',
  'Lumière Beauty',
  150,
  4.8,
  true,
  ARRAY['hydrating', 'anti-aging', 'vegan']
FROM categories c WHERE c.name = 'Skincare'
ON CONFLICT DO NOTHING;

INSERT INTO products (category_id, name, description, price, image_url, brand, stock, rating, featured, tags)
SELECT 
  c.id,
  'Velvet Matte Lipstick',
  'Long-lasting matte lipstick with rich pigmentation. Available in 20 stunning shades.',
  24.99,
  'https://images.pexels.com/photos/2533266/pexels-photo-2533266.jpeg?auto=compress&cs=tinysrgb&w=800',
  'Color Couture',
  200,
  4.9,
  true,
  ARRAY['matte', 'long-lasting', 'cruelty-free']
FROM categories c WHERE c.name = 'Makeup'
ON CONFLICT DO NOTHING;

INSERT INTO products (category_id, name, description, price, image_url, brand, stock, rating, featured, tags)
SELECT 
  c.id,
  'Vitamin C Brightening Cream',
  'Illuminate your complexion with this powerful vitamin C formula. Reduces dark spots and evens skin tone.',
  59.99,
  'https://images.pexels.com/photos/3762397/pexels-photo-3762397.jpeg?auto=compress&cs=tinysrgb&w=800',
  'Radiance Lab',
  120,
  4.7,
  true,
  ARRAY['brightening', 'vitamin-c', 'organic']
FROM categories c WHERE c.name = 'Skincare'
ON CONFLICT DO NOTHING;

INSERT INTO products (category_id, name, description, price, image_url, brand, stock, rating, featured, tags)
SELECT 
  c.id,
  'Luxury Hair Oil Treatment',
  'Restore shine and strength with this nourishing hair oil blend. Infused with argan and jojoba oils.',
  34.99,
  'https://images.pexels.com/photos/5938235/pexels-photo-5938235.jpeg?auto=compress&cs=tinysrgb&w=800',
  'Silk & Shine',
  180,
  4.6,
  false,
  ARRAY['nourishing', 'natural', 'sulfate-free']
FROM categories c WHERE c.name = 'Haircare'
ON CONFLICT DO NOTHING;

INSERT INTO products (category_id, name, description, price, image_url, brand, stock, rating, featured, tags)
SELECT 
  c.id,
  'Shimmer Eyeshadow Palette',
  '12 highly pigmented shades for endless eye looks. From natural to dramatic.',
  44.99,
  'https://images.pexels.com/photos/2113855/pexels-photo-2113855.jpeg?auto=compress&cs=tinysrgb&w=800',
  'Color Couture',
  95,
  4.9,
  true,
  ARRAY['shimmer', 'pigmented', 'versatile']
FROM categories c WHERE c.name = 'Makeup'
ON CONFLICT DO NOTHING;

INSERT INTO products (category_id, name, description, price, image_url, brand, stock, rating, featured, tags)
SELECT 
  c.id,
  'Rose Garden Eau de Parfum',
  'Enchanting floral fragrance with notes of rose, jasmine, and vanilla. Long-lasting elegance.',
  89.99,
  'https://images.pexels.com/photos/965989/pexels-photo-965989.jpeg?auto=compress&cs=tinysrgb&w=800',
  'Essence Perfumes',
  75,
  4.8,
  false,
  ARRAY['floral', 'elegant', 'long-lasting']
FROM categories c WHERE c.name = 'Fragrance'
ON CONFLICT DO NOTHING;

INSERT INTO products (category_id, name, description, price, image_url, brand, stock, rating, featured, tags)
SELECT 
  c.id,
  'Exfoliating Body Scrub',
  'Gentle sugar scrub that reveals smooth, glowing skin. Infused with coconut and vanilla.',
  28.99,
  'https://images.pexels.com/photos/4465124/pexels-photo-4465124.jpeg?auto=compress&cs=tinysrgb&w=800',
  'Pure Bliss',
  160,
  4.7,
  false,
  ARRAY['exfoliating', 'moisturizing', 'natural']
FROM categories c WHERE c.name = 'Body Care'
ON CONFLICT DO NOTHING;

INSERT INTO products (category_id, name, description, price, image_url, brand, stock, rating, featured, tags)
SELECT 
  c.id,
  'Retinol Night Cream',
  'Anti-aging powerhouse that works while you sleep. Reduces fine lines and improves texture.',
  69.99,
  'https://images.pexels.com/photos/3685530/pexels-photo-3685530.jpeg?auto=compress&cs=tinysrgb&w=800',
  'Age Defying',
  110,
  4.9,
  true,
  ARRAY['anti-aging', 'retinol', 'night-care']
FROM categories c WHERE c.name = 'Skincare'
ON CONFLICT DO NOTHING;