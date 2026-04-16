CREATE DATABASE IF NOT EXISTS LogiTrack;
use LogiTrack;
CREATE TABLE IF NOT EXISTS Company (
    company_id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(100) NOT NULL,
    contact VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    address TEXT,
    reg_date DATE DEFAULT (CURDATE())
);
INSERT INTO Company (company_name, contact, email, phone, address) VALUES
('Unified Cargo Systems', 'Patricia Taylor', 'unified@cargo.com', '+1-555-0110', '741 Union Sq, Detroit, MI 48201'),
('Global Inc.', 'Kevin Herry', 'info23@globallog.com', '+1-888-0101', '123 Logistics Blvd, Chicago, IL 60601'),
('Alpha Distribution', 'Michael Porta', 'alphadis@distribution.com', '+1-545-0107', '147 Supply Ave, Boston, MA 02101'),
('Eco Transit', 'Sarah Glory', 'ecotra@ecotransit.com', '+1-555-0104', '321 Green Way, Denver, CO 80201'),
('Transport Co.', 'Maria Grace', 'contact@swifttrans.com', '+1-786-0102', '456 Highway Ave, Dallas, TX 75201'),
('Metro Express', 'David John', 'metroex@deliveryexpress.com', '+1-543-0105', '654 Urban Rd, Miami, FL 33101'),
('Oceanic Transport', 'Emily Davis', 'oceanic@transport.com', '+1-512-0108', '258 Marine Dr, San Diego, CA 92101'),
('Pioneer Logistics', 'James Right', 'pioneer@logistics.com', '+1-555-0109', '369 Frontier Ln, Phoenix, AZ 85001'),
('Primt Solutions', 'Alex Chen', 'prime34@primefreight.com', '+1-666-0193', '789 Cargo St, Atlanta, GA 30301'),
('Continental Shipping', 'Lisa Kelly', 'shipping@continental.com', '+1-765-0106', '987 Port St, Seattle, WA 98101');

CREATE TABLE Fleet (
    fleet_id INT PRIMARY KEY AUTO_INCREMENT,
    fleet_name VARCHAR(100) NOT NULL,
    company_id INT NOT NULL,
    location VARCHAR(100),
    est_date DATE,
    FOREIGN KEY (company_id) REFERENCES Company(company_id) ON DELETE CASCADE
);
INSERT INTO Fleet (fleet_name, company_id, location, est_date) VALUES
('Great Lakes', 10, 'Detroit, MI', '2017-07-19'),
('Midwest Fleet', 1, 'Chicago, IL', '2018-03-15'),
('New England Division', 7, 'Boston, MA', '2016-09-12'),
('Southwest Division', 2, 'Dallas, TX', '2019-06-22'),
('Chicago Refrigerated', 1, 'Chicago, IL', '2020-11-03'),
('Denver Green', 4,'Denver, CO', '2020-01-10'),
('Pacific Northwest', 6, 'Seattle, WA', '2018-05-20'),
('Atlanta Hub', 3, 'Atlanta, GA', '2017-11-30'),
('California Coastal', 8, 'San Diego, CA', '2021-02-28'),
('Arizona Desert', 9, 'Phoenix, AZ', '2019-04-05'),
('Florida Express', 5, 'Miami, FL', '2019-08-14'),
('Texas Haul', 2, 'Houston, TX', '2019-10-25');

CREATE TABLE Vehicle (
    vehicle_id INT PRIMARY KEY AUTO_INCREMENT,
    reg_no VARCHAR(20) UNIQUE NOT NULL,
    fleet_id INT NOT NULL,
    vehicle_type ENUM('Truck', 'Van', 'Trailer', 'Refrigerated', 'Flatbed') NOT NULL,
    make VARCHAR(50),
    model VARCHAR(50),
    year INT CHECK (year >= 2000),
    capacity_kg DECIMAL(10,2) CHECK (capacity_kg > 0),
    status ENUM('Active', 'In Maintenance', 'Out of Service') DEFAULT 'Active',
    FOREIGN KEY (fleet_id) REFERENCES Fleet(fleet_id) ON DELETE CASCADE
);
INSERT INTO Vehicle (reg_no, fleet_id, vehicle_type, make, model, year, capacity_kg, status) VALUES
('TX-DEF456', 2, 'Van', 'Ford', 'Transit', 2021, 3500.00, 'Active'),
('CO-JKL012', 4, 'Refrigerated', 'Thermo King', 'Reefer', 2022, 15000.00, 'Active'),
('GA-GHI789', 3, 'Trailer', 'Great Dane', 'Dry Van', 2019, 25000.00, 'Active'),
('IL-ABC123', 1, 'Truck', 'Freightliner', 'Cascadia', 2020, 18000.00, 'Active'),
('MA-STU901', 7, 'Truck', 'Volvo', 'VNL', 2021, 19000.00, 'Active'),
('WA-PQR678', 6, 'Flatbed', 'Kenworth', 'T680', 2018, 22000.00, 'Active'),
('MI-BCD890', 10, 'Refrigerated', 'Carrier', 'Vector', 2022, 16000.00, 'Active'),
('CA-VWX234', 8, 'Van', 'Ram', 'Promaster', 2019, 3000.00, 'Active'),
('FL-MNO345', 5, 'Van', 'Mercedes-Benz', 'Sprinter', 2020, 4000.00, 'In Maintenance'),
('AZ-YZA567', 9, 'Trailer', 'Utility', 'Dry Van', 2020, 20000.00, 'Out of Service'),
('FL-QRS345', 5, 'Truck', 'Freightliner', 'M2', 2020, 12000.00, 'Active');

CREATE TABLE Driver (
    driver_id INT PRIMARY KEY AUTO_INCREMENT,
    company_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    license_no VARCHAR(30) UNIQUE NOT NULL,
    license_type ENUM('Class A', 'Class B', 'Class C') NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    hire_date DATE DEFAULT (CURDATE()),
    status ENUM('Active', 'On Leave', 'Inactive') DEFAULT 'Active',
    FOREIGN KEY (company_id) REFERENCES Company(company_id) ON DELETE CASCADE
);
INSERT INTO Driver (company_id, first_name, last_name, license_no, license_type, phone, email, hire_date, status) VALUES
(1, 'Daniel', 'King', 'DL-11223344', 'Class A', '+1-555-0211', 'daniel@globallogistics.com', '2021-11-03', 'Active'),
(9, 'Jason', 'Allen', 'DL-90123456', 'Class B', '+1-546-9879', 'jason@logistics.com', '2020-04-05', 'Inactive'),
(1, 'Mary', 'Kelly', 'DL-12345678', 'Class A', '+1-456-0201', 'kelmary56@globallogistics.com', '2020-04-15', 'Active'),
(2, 'Tom', 'Martin', 'DL-23456789', 'Class B', '+1-435-0292', 'tommy@swifttransport.com', '2019-07-22', 'Active'),
(5, 'Kevin', 'Harry', 'DL-56789012', 'Class B', '+1-555-3422', 'kevinha@deliveryexp.com', '2016-08-14', 'Active'),
(6, 'Porta', 'Lewis', 'DL-67890123', 'Class C', '+1-453-2667', 'lewwyp@continental.com', '2019-05-20', 'Active'),
(7, 'Steven', 'Bill', 'DL-78901234', 'Class B', '+1-2135-7021', 'steven@distribution.com', '2019-09-12', 'Active'),
(8, 'Melissa', 'Hall', 'DL-89012345', 'Class C', '+1-555-0208', 'melissa@transport.com', '2022-02-28', 'Active'),
(3, 'Brian', 'Wilson', 'DL-34567890', 'Class A', '+1-555-0211', 'brian@primefr.com', '2018-10-10', 'On Leave'),
(10, 'Nicole', 'Young', 'DL-01234567', 'Class A', '+1-275-0210', 'nicole@cargo.com', '2018-07-19', 'Active'),
(4, 'Kenneth', 'Clarky', 'DL-45678901', 'Class A', '+1-223-0204', 'ken56@ecotransit2.com', '2021-06-23', 'Active'),
(2, 'Michelle', 'Scott', 'DL-22334455', 'Class B', '+1-786-5987', 'michelle@swifttransport.com', '2020-10-25', 'Active');

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    address TEXT,
    customer_type ENUM('Business', 'Individual') DEFAULT 'Business',
    reg_date DATE DEFAULT (CURDATE())
);
INSERT INTO Customer (customer_name, contact_person, email, phone, address, customer_type) VALUES
('Pharma Health', 'Dr. Lisa Green', 'distribution@pharmah.com', '+1-257-8563', '500 Medical Blvd, New Jersey, NJ 04281', 'Business'),
('Tech Gadgets', 'Mark Hillson', 'logistics@techgadg.com', '+1-786-2365', '276 Tech Park, Austin, TX 47367', 'Business'),
('John Smith', NULL, 'john.smith@email.com', '+1-555-0311', '123 Personal Ave, Denver, CO 80202', 'Individual'),
('Auto Parts Supply', 'Jasper Relly', 'auto@partssupply.com', '+1-234-7532', '978 Industrial Ave, Detroit, MI 44992', 'Business'),
('Home Furniture', 'Cyrus Steve', 'delivery@homfurnit.com', '+1-367-1123', '765 Home St, Orlando, FL 32801', 'Business'),
('Electronics Beast', 'Paul Luke', 'ship@bbeaselectronic.com', '+1-237-8353', '612 Circuit Ln, San Jose, CA 92461', 'Business'),
('Fashion Retail', 'Cossy Lee', 'shipping@fashionretail.com', '+1-423-4546', '313 Mall Rd, Los Angeles, CA 95841', 'Business'),
('Building LesCorp', 'John Vin', 'materles@buildingcor.com', '+1-765-0308', '232 Construction Way, Atlanta, GA 30302', 'Business'),
('Beverage Distributors', 'Laura Evans', 'beverage@distributors.com', '+1-555-0309', '900 Brewery Ave, St. Louis, MO 63101', 'Business'),
('Maria Garcia', NULL, 'maria.garcia@email.com', '+1-555-0312', '456 Family Rd, Phoenix, AZ 85002', 'Individual');

CREATE TABLE Warehouse (
    warehouse_id INT PRIMARY KEY AUTO_INCREMENT,
    warehouse_name VARCHAR(100) NOT NULL,
    location VARCHAR(200) NOT NULL,
    capacity_sqft DECIMAL(10,2),
    contact_person VARCHAR(100),
    phone VARCHAR(20),
    operational_hours VARCHAR(50)
);
INSERT INTO Warehouse (warehouse_name, location, capacity_sqft, contact_person, phone, operational_hours) VALUES
('Miami Warehouse', 'Miami, FL', 555675.00, 'Carlos Felix', '+1-235-0405', '24/7'),
('Chicago Distribution Center', 'Chicago, IL', 50000.00, 'Mike John', '+1-555-6654', '24/7'),
('Phoenix Desert Warehouse', 'Phoenix, AZ', 38000.00, 'James Delly', '+1-324-0454', '8:00-18:00'),
('Atlanta Logistics Park', 'Atlanta, GA', 60000.00, 'Davis Will', '+1-883-7603', '24/7'),
('Terminal Coast', 'Seattle, WA', 48000.00, 'Linda Chen', '+1-774-9876', '5:00-21:00'),
('New England Center', 'Boston, MA', 40000.00, 'Aaron Miller', '+1-367-4425', '7:00-19:00'),
('Denver Storage', 'Denver CO', 35000.00, 'Jennifer Bake', '+1-736-3525', '8:00-20:00'),
('San Diego Coastal Depot', 'San Diego, CA', 42000.00, 'Amy Teddy', '+1-636-0852', '6:00-22:00'),
('Dallas Hub', 'Dallas, TX', 45000.00, 'Sarah Zara', '+1-212-2542', '6:00-22:00'),
('Detroit Industrial Center', 'Detroit, MI', 52000.00, 'Patricia George', '+1-555-0410', '24/7');

CREATE TABLE Shipment (
    shipment_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    company_id INT NOT NULL,
    origin_warehouse_id INT NOT NULL,
    destination_warehouse_id INT NOT NULL,
    description TEXT,
    weight_kg DECIMAL(10,2) CHECK (weight_kg > 0),
    volume_cubic_m DECIMAL(10,2),
    priority ENUM('Low', 'Medium', 'High', 'Urgent') DEFAULT 'Medium',
    status ENUM('Pending', 'Assigned', 'In Transit', 'Delivered', 'Cancelled') DEFAULT 'Pending',
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id) ON DELETE CASCADE,
    FOREIGN KEY (company_id) REFERENCES Company(company_id) ON DELETE CASCADE,
    FOREIGN KEY (origin_warehouse_id) REFERENCES Warehouse(warehouse_id),
    FOREIGN KEY (destination_warehouse_id) REFERENCES Warehouse(warehouse_id),
    CHECK (origin_warehouse_id != destination_warehouse_id)
);
INSERT INTO Shipment (customer_id, company_id, origin_warehouse_id, destination_warehouse_id, description, weight_kg, volume_cubic_m, priority, status) VALUES
(5, 6, 6, 8, 'Toys and games', 1500.00, 10.00, 'Low', 'Delivered'),
(1, 1, 1, 3, 'Books', 1000.00, 7.00, 'Low', 'Assigned'),
(9, 7, 7, 9, 'Office supplies', 1200.00, 8.00, 'Medium', 'In Transit'),
(10, 10, 10, 2, 'Sporting goods', 2500.00, 15.00, 'Medium', 'Pending'),
(4, 4, 4, 6, 'Tech gadgets', 3500.00, 18.00, 'Low', 'Delivered'),
(7, 2, 2, 4, 'Furniture parts', 5000.00, 35.00, 'High', 'In Transit'),
(2, 3, 3, 5, 'Farm equipment', 6000.00, 45.00, 'Medium', 'Pending'),
(6, 9, 9, 1, 'Medical equipment', 4000.00, 25.00, 'Urgent', 'Delivered'),
(8, 8, 8, 10, 'Kitchen appliances', 3000.00, 20.00, 'High', 'Assigned'),
(3, 5, 5, 7, 'Cosmetic products', 800.00, 5.00, 'Medium', 'Assigned');

CREATE TABLE Route (
    route_id INT PRIMARY KEY AUTO_INCREMENT,
    route_name VARCHAR(100) NOT NULL,
    start_warehouse_id INT NOT NULL,
    end_warehouse_id INT NOT NULL,
    estimated_distance_km DECIMAL(10,2) CHECK (estimated_distance_km > 0),
    estimated_duration_hours DECIMAL(5,2) CHECK (estimated_duration_hours > 0),
    standard_fuel_consumption_l DECIMAL(10,2),
    FOREIGN KEY (start_warehouse_id) REFERENCES Warehouse(warehouse_id),
    FOREIGN KEY (end_warehouse_id) REFERENCES Warehouse(warehouse_id),
    CHECK (start_warehouse_id != end_warehouse_id)
);
INSERT INTO Route (route_name, start_warehouse_id, end_warehouse_id, estimated_distance_km, estimated_duration_hours, standard_fuel_consumption_l) VALUES
('San Diego-Phoenix Desert', 8, 9, 560.00, 6.00, 170.00),
('Chicago-Dallas Corridor', 1, 2, 1287.00, 13.50, 380.00),
('Atlanta-Denver Mountain', 3, 4, 2260.00, 22.00, 670.00),
('Dallas-Atlanta Express', 2, 3, 1165.00, 12.00, 350.00),
('Miami-Seattle Cross Country', 5, 6, 5300.00, 52.00, 1580.00),
('Seattle-Boston Transcontinental', 6, 7, 4800.00, 48.00, 1430.00),
('Denver-Miami Coastline', 4, 5, 3300.00, 32.00, 980.00),
('Boston-San Diego Coastal', 7, 8, 4700.00, 46.00, 1400.00),
('Phoenix-Detroit Heartland', 9, 10, 2800.00, 28.00, 830.00),
('Detroit-Chicago Loop', 10, 1, 450.00, 4.50, 135.00);

CREATE TABLE Trip (
    trip_id INT PRIMARY KEY AUTO_INCREMENT,
    vehicle_id INT NOT NULL,
    driver_id INT NOT NULL,
    route_id INT,
    start_time DATETIME,
    end_time DATETIME,
    status ENUM('Scheduled', 'In Progress', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    total_distance_km DECIMAL(10,2) CHECK (total_distance_km >= 0),
    notes TEXT,
    FOREIGN KEY (vehicle_id) REFERENCES Vehicle(vehicle_id) ON DELETE CASCADE,
    FOREIGN KEY (driver_id) REFERENCES Driver(driver_id) ON DELETE CASCADE,
    FOREIGN KEY (route_id) REFERENCES Route(route_id) ON DELETE SET NULL,
    CHECK (end_time IS NULL OR end_time > start_time)
);
INSERT INTO Trip (vehicle_id, driver_id, route_id, start_time, end_time, status, total_distance_km, notes) VALUES
(1, 1, 1, '2024-02-01 08:00:00', '2024-02-01 21:30:00', 'Completed', 1290.50, 'On-time delivery, good weather'),
(2, 2, 2, '2024-02-02 09:30:00', '2024-02-02 21:15:00', 'Completed', 1168.00, 'Minor traffic delay'),
(3, 3, 3, '2024-02-03 07:00:00', NULL, 'In Progress', 1200.00, 'En route, mountain conditions'),
(4, 4, 4, '2024-02-04 06:00:00', NULL, 'Scheduled', NULL, 'Pre-trip inspection needed'),
(5, 5, 5, '2024-02-05 10:00:00', '2024-02-07 14:00:00', 'Completed', 5310.75, 'Long haul completed successfully'),
(6, 6, 6, '2024-02-06 08:30:00', NULL, 'In Progress', 2500.00, 'Halfway point reached'),
(7, 7, 7, '2024-02-07 09:00:00', NULL, 'Scheduled', NULL, 'Waiting for final clearance'),
(8, 8, 8, '2024-02-08 11:00:00', '2024-02-08 17:10:00', 'Completed', 565.25, 'Desert route, high temperatures'),
(9, 9, 9, '2024-02-09 07:30:00', '2024-02-10 11:45:00', 'Completed', 2815.00, 'Overnight rest included'),
(10, 10, 10, '2024-02-10 13:00:00', '2024-02-10 17:30:00', 'Completed', 452.80, 'Short urban delivery');


CREATE TABLE Maintenance (
    maintenance_id INT PRIMARY KEY AUTO_INCREMENT,
    vehicle_id INT NOT NULL,
    maintenance_type ENUM('Routine', 'Repair', 'Inspection', 'Emergency') NOT NULL,
    description TEXT,
    cost DECIMAL(10,2) CHECK (cost >= 0),
    start_date DATE NOT NULL,
    end_date DATE,
    status ENUM('Scheduled', 'In Progress', 'Completed') DEFAULT 'Scheduled',
    FOREIGN KEY (vehicle_id) REFERENCES Vehicle(vehicle_id) ON DELETE CASCADE,
    CHECK (end_date IS NULL OR end_date >= start_date)
);
INSERT INTO Maintenance (vehicle_id, maintenance_type, description, cost, start_date, end_date, status) VALUES
(5, 'Repair', 'Engine overheating issue, replace thermostat', 850.00, '2024-01-15', '2024-01-17', 'Completed'),
(9, 'Emergency', 'Brake system failure, immediate repair', 2200.00, '2024-01-20', '2024-01-25', 'Completed'),
(1, 'Routine', 'Regular oil change and filter replacement', 120.00, '2024-02-01', '2024-02-01', 'Completed'),
(3, 'Inspection', 'Annual safety inspection', 300.00, '2024-02-05', '2024-02-05', 'Completed'),
(7, 'Routine', 'Tire rotation and alignment', 180.00, '2024-02-10', NULL, 'In Progress'),
(2, 'Repair', 'Transmission fluid leak', 650.00, '2024-02-12', NULL, 'Scheduled'),
(4, 'Routine', 'Preventive maintenance check', 200.00, '2024-02-15', NULL, 'Scheduled'),
(6, 'Inspection', 'Brake system inspection', 250.00, '2024-01-30', '2024-01-30', 'Completed'),
(8, 'Emergency', 'Flat tire replacement on highway', 400.00, '2024-02-03', '2024-02-03', 'Completed'),
(10, 'Routine', 'Battery check and replacement', 350.00, '2024-02-08', '2024-02-08', 'Completed');

CREATE TABLE Invoice (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    shipment_id INT UNIQUE NOT NULL,
    customer_id INT NOT NULL,
    issue_date DATE DEFAULT (CURDATE()),
    due_date DATE,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    tax DECIMAL(10,2) DEFAULT 0,
    total_amount DECIMAL(10,2) GENERATED ALWAYS AS (amount + tax) STORED,
    status ENUM('Pending', 'Paid', 'Overdue') DEFAULT 'Pending',
    FOREIGN KEY (shipment_id) REFERENCES Shipment(shipment_id) ON DELETE CASCADE,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id) ON DELETE CASCADE,
    CHECK (due_date IS NULL OR due_date >= issue_date)
);
INSERT INTO Invoice (shipment_id, customer_id, issue_date, due_date, amount, tax, status) VALUES
(1, 1, '2024-02-02', '2024-03-02', 1250.00, 87.50, 'Paid'),
(2, 2, '2024-02-03', '2024-03-03', 850.00, 59.50, 'Pending'),
(3, 3, '2024-02-04', '2024-03-04', 950.00, 66.50, 'Pending'),
(4, 4, '2024-02-05', '2024-03-05', 2100.00, 147.00, 'Paid'),
(5, 5, '2024-02-06', '2024-03-06', 3200.00, 224.00, 'Overdue'),
(6, 6, '2024-02-07', '2024-03-07', 1800.00, 126.00, 'Paid'),
(7, 7, '2024-02-08', '2024-03-08', 1100.00, 77.00, 'Pending'),
(8, 8, '2024-02-09', '2024-03-09', 2900.00, 203.00, 'Pending'),
(9, 9, '2024-02-10', '2024-03-10', 750.00, 52.50, 'Paid'),
(10, 10, '2024-02-11', '2024-03-11', 680.00, 47.60, 'Paid');



CREATE TABLE Fuel_Log (
    fuel_log_id INT PRIMARY KEY AUTO_INCREMENT,
    vehicle_id INT NOT NULL,
    trip_id INT,
    fuel_date DATE NOT NULL,
    fuel_amount_l DECIMAL(10,2) NOT NULL CHECK (fuel_amount_l > 0),
    cost DECIMAL(10,2) NOT NULL CHECK (cost > 0),
    odometer_reading_km DECIMAL(10,2) NOT NULL CHECK (odometer_reading_km >= 0),
    station_name VARCHAR(100),
    FOREIGN KEY (vehicle_id) REFERENCES Vehicle(vehicle_id) ON DELETE CASCADE,
    FOREIGN KEY (trip_id) REFERENCES Trip(trip_id) ON DELETE SET NULL
);
INSERT INTO Fuel_Log (vehicle_id, trip_id, fuel_date, fuel_amount_l, cost, odometer_reading_km, station_name) VALUES
(1, 1, '2024-02-01', 190.50, 225.75, 12500.00, 'Fuel Stop'),
(2, 2, '2024-02-02', 130.25, 180.38, 18750.00, 'Texas Plaza'),
(3, 3, '2024-02-03', 670.00, 300.00, 22500.00, 'Mountain Pass '),
(1, NULL, '2024-02-05', 75.00, 120.00, 12800.00, 'City Center'),
(5, 5, '2024-02-06', 300.75, 526.13, 15200.00, 'Country Fuel'),
(6, 6, '2024-02-07', 180.50, 420.75, 19800.00, 'Pacific Fuel'),
(4, NULL, '2024-02-08', 105.25, 142.88, 16500.00, 'Denver Depot'),
(8, 8, '2024-02-08', 70.00, 90.00, 14200.00, 'Desert Oasis'),
(9, 9, '2024-02-09', 2050.00, 270.00, 21000.00, 'Heartland Fuel'),
(10, 10, '2024-02-10', 55.25, 60.38, 11800.00, 'Urban Stop');

CREATE TABLE Trip_Shipment (
    trip_shipment_id INT PRIMARY KEY AUTO_INCREMENT,
    trip_id INT NOT NULL,
    shipment_id INT NOT NULL,
    loaded_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    unloaded_time DATETIME,
    load_position VARCHAR(50),
    FOREIGN KEY (trip_id) REFERENCES Trip(trip_id) ON DELETE CASCADE,
    FOREIGN KEY (shipment_id) REFERENCES Shipment(shipment_id) ON DELETE CASCADE,
    UNIQUE KEY unique_trip_shipment (trip_id, shipment_id),
    CHECK (unloaded_time IS NULL OR unloaded_time > loaded_time)
);
INSERT INTO Trip_Shipment (trip_id, shipment_id, loaded_time, unloaded_time, load_position) VALUES
(1, 1, '2024-02-01 08:30:00', '2024-02-01 21:00:00', 'Front'),
(2, 2, '2024-02-02 10:00:00', NULL, 'Middle'),
(3, 3, '2024-02-03 07:30:00', NULL, 'Rear'),
(4, 4, '2024-02-01 09:00:00', '2024-02-01 20:30:00', 'Middle'),
(5, 5, '2024-02-05 10:30:00', '2024-02-07 13:30:00', 'Front'),
(6, 6, '2024-02-06 09:00:00', NULL, 'Rear'),
(5, 7, '2024-02-05 11:00:00', '2024-02-07 14:00:00', 'Middle'),
(8, 8, '2024-02-08 11:30:00', '2024-02-08 16:45:00', 'Front'),
(9, 9, '2024-02-09 08:00:00', '2024-02-10 11:15:00', 'Middle'),
(10, 10, '2024-02-10 13:30:00', '2024-02-10 17:00:00', 'Rear');

CREATE TABLE Driver_Vehicle (
    driver_vehicle_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    certification_date DATE NOT NULL,
    expiry_date DATE,
    status ENUM('Active', 'Expired', 'Revoked') DEFAULT 'Active',
    FOREIGN KEY (driver_id) REFERENCES Driver(driver_id) ON DELETE CASCADE,
    FOREIGN KEY (vehicle_id) REFERENCES Vehicle(vehicle_id) ON DELETE CASCADE,
    UNIQUE KEY unique_driver_vehicle (driver_id, vehicle_id),
    CHECK (expiry_date IS NULL OR expiry_date > certification_date)
);
INSERT INTO Driver_Vehicle (driver_id, vehicle_id, certification_date, expiry_date, status) VALUES
(1, 1, '2020-04-01', '2025-04-01', 'Active'),
(2, 2, '2019-08-01', '2024-08-01', 'Active'),
(3, 3, '2019-01-15', '2024-01-15', 'Active'),
(4, 4, '2021-02-01', '2026-02-01', 'Expired'),
(5, 5, '2020-09-01', '2025-09-01', 'Active'),
(6, 6, '2019-06-01', '2024-06-01', 'Active'),
(7, 7, '2017-10-01', '2024-10-01', 'Active'),
(8, 8, '2022-03-01', '2027-03-01', 'Active'),
(9, 9, '2020-05-01', '2023-05-01', 'Expired'),
(10, 10, '2018-08-01', '2024-08-01', 'Active');

CREATE TABLE Payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    invoice_id INT NOT NULL,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    payment_method ENUM('Credit Card', 'Bank Transfer', 'Cash', 'Check', 'Digital Wallet') NOT NULL,
    reference_no VARCHAR(100),
    status ENUM('Completed', 'Failed', 'Pending') DEFAULT 'Completed',
    FOREIGN KEY (invoice_id) REFERENCES Invoice(invoice_id) ON DELETE CASCADE
);
INSERT INTO Payment (invoice_id, payment_date, amount, payment_method, reference_no, status) VALUES
(1, '2024-02-05 14:30:00', 1337.50, 'Bank Transfer', 'BT-20240205-001', 'Completed'),
(4, '2024-02-08 10:15:00', 2247.00, 'Credit Card', 'CC-20240208-004', 'Completed'),
(6, '2024-02-10 16:45:00', 1926.00, 'Bank Transfer', 'BT-20240210-006', 'Completed'),
(9, '2024-02-12 11:30:00', 802.50, 'Digital Wallet', 'DW-20240212-009', 'Completed'),
(7, '2024-02-13 09:20:00', 727.60, 'Credit Card', 'CC-20240213-010', 'Completed'),
(8, '2024-02-14 13:10:00', 321.00, 'Cash', 'CASH-20240214-011', 'Completed'),
(5, '2024-02-15 15:45:00', 449.40, 'Check', 'CHK-20240215-012', 'Completed'),
(10, '2024-02-16 14:00:00', 909.50, 'Bank Transfer', 'BT-20240216-002', 'Failed'),
(2, '2024-02-17 10:30:00', 909.50, 'Credit Card', 'CC-20240217-002', 'Completed'),
(3, '2024-02-18 11:15:00', 1016.50, 'Digital Wallet', 'DW-20240218-003', 'Pending');