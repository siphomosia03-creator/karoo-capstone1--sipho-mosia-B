CREATE TABLE suppliers (
    supplier_id INTEGER PRIMARY KEY,
    farm_name VARCHAR(100) NOT NULL UNIQUE,
    region VARCHAR(50) NOT NULL,
    contact_person VARCHAR(100),
    phone VARCHAR(20)
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    supplier_id INTEGER NOT NULL,
    order_date DATE NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    quantity INTEGER NOT NULL CHECK(quantity > 0),
    total_price DECIMAL(12,2) NOT NULL CHECK(total_price >= 0),
    FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id)
);

CREATE TABLE Sales_Targets (
    region VARCHAR(50) NOT NULL,
    quarter VARCHAR(10) NOT NULL,
    target_amount DECIMAL(12,2) NOT NULL CHECK(target_amount >= 0),
    PRIMARY KEY (region, quarter)
);

CREATE TABLE Certifications (
    certification_id INTEGER PRIMARY KEY,
    supplier_id INTEGER NOT NULL,
    certification_name VARCHAR(100) NOT NULL,
    issue_date DATE NOT NULL,
    expiry_date DATE NOT NULL,
    FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id)
);

CREATE TABLE Harvest_Log (
    harvest_id INTEGER PRIMARY KEY,
    supplier_id INTEGER NOT NULL,
    harvest_date DATE NOT NULL,
    crop_type VARCHAR(100) NOT NULL,
    quantity_harvested DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id)
);