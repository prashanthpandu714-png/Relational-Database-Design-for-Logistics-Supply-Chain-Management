SELECT c.company_name, COUNT(DISTINCT s.shipment_id) AS total_shipments, SUM(p.amount) AS total_revenue_received
    FROM Company c
    JOIN Shipment s ON c.company_id = s.company_id
    JOIN Invoice i ON s.shipment_id = i.shipment_id
    JOIN Payment p ON i.invoice_id = p.invoice_id AND p.status = 'Completed'
    GROUP BY c.company_name
    ORDER BY total_revenue_received DESC;
    
    SELECT s.shipment_id, s.description, s.priority, t.start_time, d.first_name, d.last_name, v.reg_no
    FROM Shipment s
    JOIN Trip_Shipment ts ON s.shipment_id = ts.shipment_id
    JOIN Trip t ON ts.trip_id = t.trip_id
    JOIN Driver d ON t.driver_id = d.driver_id
    JOIN Vehicle v ON t.vehicle_id = v.vehicle_id
    WHERE ts.unloaded_time IS NULL AND s.status = 'In Transit'
    ORDER BY s.priority DESC, t.start_time;
    
    SELECT c.customer_id, c.customer_name, c.customer_type,
           SUM(p.amount) AS total_paid,
           CASE WHEN SUM(p.amount) > 10000 THEN 'Platinum'
                WHEN SUM(p.amount) > 5000 THEN 'Gold'
                WHEN SUM(p.amount) > 2000 THEN 'Silver'
                ELSE 'Bronze' END AS customer_tier,
           RANK() OVER (PARTITION BY c.customer_type ORDER BY SUM(p.amount) DESC) AS rank_in_category
    FROM Customer c
    JOIN Invoice i ON c.customer_id = i.customer_id
    JOIN Payment p ON i.invoice_id = p.invoice_id AND p.status = 'Completed'
    GROUP BY c.customer_id, c.customer_name, c.customer_type
    ORDER BY total_paid DESC;
    
    SELECT v.reg_no, v.vehicle_type,
           SUM(t.total_distance_km) AS total_km,
           SUM(fl.fuel_amount_l) AS total_fuel_l,
           SUM(fl.cost) AS total_fuel_cost,
           ROUND(SUM(t.total_distance_km) / SUM(fl.fuel_amount_l), 2) AS avg_km_per_l
    FROM Vehicle v
    JOIN Trip t ON v.vehicle_id = t.vehicle_id
    JOIN Fuel_Log fl ON t.trip_id = fl.trip_id
    WHERE t.status = 'Completed'
    GROUP BY v.vehicle_id, v.reg_no, v.vehicle_type
    HAVING total_fuel_l > 0
    ORDER BY avg_km_per_l DESC;
    
    
    
SELECT c.customer_name, c.customer_type,
  COUNT(i.invoice_id) AS overdue_invoices_count,
  SUM(i.total_amount) AS total_amount_due
FROM Customer c
JOIN Invoice i ON c.customer_id = i.customer_id
WHERE i.status IN ('Pending', 'Overdue')
GROUP BY c.customer_id
HAVING total_amount_due > (SELECT AVG(total_amount) FROM Invoice)
ORDER BY total_amount_due DESC;
    
    UPDATE Trip SET status = 'Completed', end_time = NOW() WHERE trip_id = 3;
    UPDATE Shipment s JOIN Trip_Shipment ts ON s.shipment_id = ts.shipment_id
    SET s.status = 'Delivered' WHERE ts.trip_id = 3;
    UPDATE Trip_Shipment SET unloaded_time = NOW() WHERE trip_id = 3 AND unloaded_time IS NULL;
    
    
    UPDATE Shipment
    SET priority = 'High'
    WHERE customer_id = (SELECT customer_id FROM Customer WHERE customer_name = 'Pharma Health')
    AND status = 'Pending';


DELETE FROM Vehicle WHERE vehicle_id = 10;


