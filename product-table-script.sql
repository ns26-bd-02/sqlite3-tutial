
-- ============================================
-- DATABASE: E-commerce
-- TABLE: products
-- DEMO ROWS: 50
-- ============================================

DROP TABLE IF EXISTS products;

CREATE TABLE products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,

    -- Basic information
    name TEXT NOT NULL,
    slug TEXT NOT NULL UNIQUE,
    sku TEXT NOT NULL UNIQUE,
    description TEXT,
    short_description TEXT,

    -- Classification
    category TEXT NOT NULL,
    subcategory TEXT,
    brand TEXT NOT NULL,
    manufacturer TEXT,

    -- Pricing
    price REAL NOT NULL CHECK(price >= 0),
    discount_price REAL CHECK(
        discount_price IS NULL OR discount_price >= 0
    ),
    cost_price REAL CHECK(cost_price >= 0),
    currency TEXT DEFAULT 'USD',

    -- Inventory
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    min_stock_level INTEGER DEFAULT 5,
    max_stock_level INTEGER,
    stock_status TEXT DEFAULT 'in_stock',

    -- Product attributes
    color TEXT,
    size TEXT,
    weight REAL,
    dimensions TEXT,
    material TEXT,

    -- Media
    image_url TEXT,
    gallery TEXT,
    video_url TEXT,

    -- SEO
    meta_title TEXT,
    meta_description TEXT,
    meta_keywords TEXT,

    -- Statistics
    views_count INTEGER DEFAULT 0,
    sales_count INTEGER DEFAULT 0,
    rating REAL DEFAULT 0 CHECK(rating BETWEEN 0 AND 5),
    reviews_count INTEGER DEFAULT 0,

    -- Status
    is_active INTEGER DEFAULT 1 CHECK(is_active IN (0, 1)),
    is_featured INTEGER DEFAULT 0 CHECK(is_featured IN (0, 1)),
    is_new INTEGER DEFAULT 0 CHECK(is_new IN (0, 1)),

    -- Timestamps
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- DEMO DATA: 50 PRODUCTS
-- ============================================

WITH RECURSIVE numbers(n) AS (
    SELECT 1
    UNION ALL
    SELECT n + 1 FROM numbers WHERE n < 5000
)
INSERT INTO products (
    name,
    slug,
    sku,
    description,
    short_description,
    category,
    subcategory,
    brand,
    manufacturer,
    price,
    discount_price,
    cost_price,
    stock_quantity,
    color,
    size,
    weight,
    material,
    image_url,
    meta_title,
    views_count,
    sales_count,
    rating,
    reviews_count,
    is_active,
    is_featured,
    is_new
)
SELECT
    'Product ' || n,
    'product-' || n,
    'SKU-' || printf('%05d', n),
    'Detailed description for product ' || n,
    'Short description for product ' || n,

    CASE (n % 5)
        WHEN 0 THEN 'Electronics'
        WHEN 1 THEN 'Clothing'
        WHEN 2 THEN 'Accessories'
        WHEN 3 THEN 'Home & Kitchen'
        ELSE 'Sports'
    END,

    CASE (n % 5)
        WHEN 0 THEN 'Smart Devices'
        WHEN 1 THEN 'Casual Wear'
        WHEN 2 THEN 'Fashion Accessories'
        WHEN 3 THEN 'Home Appliances'
        ELSE 'Fitness'
    END,

    CASE (n % 5)
        WHEN 0 THEN 'Samsung'
        WHEN 1 THEN 'Nike'
        WHEN 2 THEN 'Apple'
        WHEN 3 THEN 'Philips'
        ELSE 'Adidas'
    END,

    'Manufacturer ' || ((n % 10) + 1),

    ROUND(20 + n * 7.5, 2),
    CASE WHEN n % 3 = 0
        THEN ROUND((20 + n * 7.5) * 0.85, 2)
        ELSE NULL
    END,
    ROUND((20 + n * 7.5) * 0.60, 2),

    (n * 7) % 100,

    CASE (n % 5)
        WHEN 0 THEN 'Black'
        WHEN 1 THEN 'White'
        WHEN 2 THEN 'Blue'
        WHEN 3 THEN 'Red'
        ELSE 'Gray'
    END,

    CASE (n % 4)
        WHEN 0 THEN 'S'
        WHEN 1 THEN 'M'
        WHEN 2 THEN 'L'
        ELSE 'XL'
    END,

    ROUND(0.2 + n * 0.15, 2),

    CASE (n % 3)
        WHEN 0 THEN 'Plastic'
        WHEN 1 THEN 'Metal'
        ELSE 'Cotton'
    END,

    'https://example.com/images/product-' || n || '.jpg',

    'Product ' || n || ' - Online Store',

    (n * 137) % 10000,
    (n * 13) % 500,
    ROUND(3.0 + (n % 20) / 10.0, 1),
    (n * 3) % 200,

    CASE WHEN n % 10 = 0 THEN 0 ELSE 1 END,
    CASE WHEN n % 5 = 0 THEN 1 ELSE 0 END,
    CASE WHEN n % 7 = 0 THEN 1 ELSE 0 END

FROM numbers;

-- ============================================
-- INDEXES
-- ============================================

CREATE INDEX idx_products_category
ON products(category);

CREATE INDEX idx_products_brand
ON products(brand);

CREATE INDEX idx_products_price
ON products(price);

CREATE INDEX idx_products_sku
ON products(sku);

CREATE INDEX idx_products_active
ON products(is_active);

CREATE INDEX idx_products_created_at
ON products(created_at);

-- ============================================
-- VERIFICATION
-- ============================================
