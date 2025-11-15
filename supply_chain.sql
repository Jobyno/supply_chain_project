-- ADDING PRIMARY KEY TO EACH TABLE

ALTER TABLE customers
ADD PRIMARY KEY (customer_id);

ALTER TABLE manufacturing
ADD PRIMARY KEY (manufacturing_id);

ALTER TABLE orders
ADD PRIMARY KEY (order_id);

ALTER TABLE products
ADD PRIMARY KEY (sku);

ALTER TABLE shipping
ADD PRIMARY KEY (shipping_id);

ALTER TABLE suppliers
ADD PRIMARY KEY (supplier_id);

-- ADDING CONSTRAINTS

ALTER TABLE orders
ADD CONSTRAINT fk_sku
FOREIGN KEY (sku) REFERENCES products(sku);

ALTER TABLE orders
ADD CONSTRAINT fk_supplier_id
FOREIGN KEY (supplier_id) REFERENCES customers(customer_id);

ALTER TABLE shipping
ADD CONSTRAINT fk_supplier_id
FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id);

ALTER TABLE manufacturing
ADD CONSTRAINT fk_sku
FOREIGN KEY (sku) REFERENCES products(sku);

ALTER TABLE suppliers
ADD CONSTRAINT fk_manufacturing_id
FOREIGN KEY (manufacturing_id) REFERENCES manufacturing(manufacturing_id);