SELECT trip_id, start_time, end_time
FROM Trips
WHERE payment_id IN (
    SELECT payment_id
    FROM Payments
    WHERE payment_id IN (
        SELECT payment_id
        FROM Payment_status
        WHERE status_type = 'Failed' OR status_type = 'Pending'));

SELECT prom.promotion_code, pas.last_name ||' '|| pas.first_name AS full_name
FROM Passengers_promotions pasp
JOIN Passengers pas ON pas.passenger_id = pasp.passenger_id
JOIN Promotions prom ON prom.promotion_id = pasp.promotion_id
WHERE prom.promotion_id IN (1, 2);

SELECT vehicle_id, vehicle_number, model
FROM Vehicles
WHERE vehicle_id IN (
	SELECT maintenance_id
	FROM Maintenances
	WHERE maintenance_id IN (
	SELECT maintenance_id
	FROM Maintenances_type
	WHERE maintenance_type_id IN (1, 2, 3)));

SELECT dr.last_name ||' '|| dr.first_name AS full_name, econ.contact_name, drem.incedent_information
FROM Driver_emergency drem
FULL JOIN Drivers dr ON dr.driver_id = drem.driver_id
FULL JOIN Emergency_contacts econ ON econ.contact_id = drem.contact_id; 

SELECT trip_id, start_location ||'/ '|| end_location AS locations
FROM Trips
WHERE payment_id IN(
	SELECT payment_id
	FROM Payments
	WHERE payment_amount >= ANY(SELECT AVG(payment_amount) FROM Payments));
	
SELECT maintenance_id, description
FROM Maintenances
WHERE maintenance_id IN (
	SELECT maintenance_type_id
	FROM Maintenances_Type
	WHERE service_cost > 5000);

SELECT last_name ||' '|| first_name AS full_name, date_of_birth
FROM Passengers
WHERE passenger_id IN(
	SELECT trip_id
	FROM Trips
	WHERE end_time BETWEEN '2023-03-21 00:00:00' AND '2023-07-31 00:00:00')
	ORDER BY last_name ASC;

SELECT tr.trip_id, model, payment_amount, tr.status, tr.start_location || '_' || tr.end_location AS locations
FROM (
    SELECT t.trip_id, vch.model, p.payment_amount, t.status, t.start_location, t.end_location
    FROM Trips t
    LEFT JOIN Payments p ON p.payment_id = t.payment_id
	LEFT JOIN Vehicles vch ON vch.vehicle_id = t.vehicle_id
    WHERE t.trip_id < 4
    GROUP BY t.trip_id, vch.model, p.payment_amount, t.status, t.start_location, t.end_location
) tr
ORDER BY trip_id ASC;

SELECT trip_id
FROM Trips
WHERE payment_id IN(
	SELECT payment_id
	FROM Payments
	WHERE payment_method = 'PayPal'
	AND payment_id IN(
		SELECT status_id
		FROM Payments_status
		WHERE status_type = 'Successful' OR status_type = 'Pending'));
		
SELECT p.*
FROM Passengers p
WHERE passenger_id IN (
    SELECT t.passenger_id
    FROM Trips t
    JOIN Payments py ON t.payment_id = py.payment_id
    WHERE py.payment_method = 'Credit Card' AND py.payment_amount > 1500);
	
SELECT p.*
FROM Passengers p
WHERE passenger_id IN (
    SELECT t.passenger_id
    FROM Trips t
    JOIN Payments py ON t.payment_id = py.payment_id
    GROUP BY t.passenger_id
    HAVING COUNT(DISTINCT py.payment_method) > 0);
	
SELECT vehicle_number, COUNT(Maintenances.maintenance_id) AS maintenance_count
FROM Vehicles
JOIN Maintenances ON Vehicles.vehicle_id = Maintenances.vehicle_id
GROUP BY Vehicles.vehicle_id
HAVING COUNT(Maintenances.maintenance_id) > 0;

SELECT v.vehicle_id, v.vehicle_number, COUNT(t.trip_id) AS trip_count
FROM Vehicles v
LEFT JOIN Trips t ON v.vehicle_id = t.vehicle_id
GROUP BY v.vehicle_id, v.vehicle_number
ORDER BY vehicle_id ASC;

SELECT vehicle_id, vehicle_number, current_location
FROM Vehicles
WHERE current_location LIKE '%Parking%';

SELECT AVG(EXTRACT(YEAR FROM CURRENT_DATE) - EXTRACT(YEAR FROM date_of_birth)) AS average_age
FROM Passengers;

SELECT Promotions.promotion_code, COUNT(Passengers_promotions.promopassenger_id) AS usage_count
FROM Promotions
LEFT JOIN Passengers_promotions ON Promotions.promotion_id = Passengers_promotions.promotion_id
GROUP BY Promotions.promotion_code
ORDER BY promotion_code DESC;

SELECT p.*
FROM Passengers p
JOIN Passengers_promotions pp ON p.passenger_id = pp.passenger_id
JOIN Promotions promo ON pp.promotion_id = promo.promotion_id
WHERE promo.promotion_code = 'FREERIDE';

SELECT p.passenger_id, p.first_name, p.last_name, SUM(py.payment_amount) AS total_amount_spent
FROM Passengers p
LEFT JOIN Trips t ON p.passenger_id = t.passenger_id
LEFT JOIN Payments py ON t.payment_id = py.payment_id
GROUP BY p.passenger_id, p.first_name, p.last_name
ORDER BY passenger_id ASC;

SELECT p.passenger_id, p.first_name, p.last_name, COUNT(f.feedback_id) AS feedback_count
FROM Passengers p
LEFT JOIN Trips t ON p.passenger_id = t.passenger_id
LEFT JOIN Feedbacks f ON t.feedback_id = f.feedback_id
GROUP BY p.passenger_id, p.first_name, p.last_name
ORDER BY first_name DESC;

SELECT AVG(p.discount_amount) AS avg_discount_amount
FROM Promotions p
JOIN Passengers_promotions pp ON p.promotion_id = pp.promotion_id;

SELECT v.vehicle_id, v.vehicle_number, v.model, v.current_location, d.first_name, d.last_name
FROM Vehicles v
LEFT JOIN Drivers d ON v.vehicle_id = d.vehicle_id
WHERE v.status = 'Available'
ORDER BY vehicle_id ASC;

SELECT p.promotion_id, p.promotion_code, p.discount_amount, p.usage_limits
FROM Promotions p
LEFT JOIN Passengers_promotions pp ON p.promotion_id = pp.promotion_id
WHERE pp.promopassenger_id IS NULL;

SELECT p.passenger_id, p.first_name, p.last_name
FROM Passengers p
LEFT JOIN Passengers_promotions pp ON p.passenger_id = pp.passenger_id
WHERE pp.passenger_id IS NULL;

SELECT p.promotion_id, p.promotion_code, COUNT(pp.passenger_id) AS num_passengers_used
FROM Promotions p
LEFT JOIN Passengers_promotions pp ON p.promotion_id = pp.promotion_id
GROUP BY p.promotion_id, p.promotion_code
ORDER BY promotion_id ASC;

SELECT d.driver_id, d.first_name, d.last_name, v.vehicle_number
FROM Drivers d
JOIN Vehicles v ON d.vehicle_id = v.vehicle_id
WHERE v.status = 'Maintenance';
