INSERT INTO Vehicles (vehicle_id, vehicle_number, model, vehicle_year, status, current_location)
VALUES
  (1, 'ABC123 02', 'POLO', '2020-01-02', 'Available', 'Parking Lot A'),
  (2, 'XYZ789 02', 'BMW', '2019-01-05', 'In Use', 'City Center Garage'),
  (3, 'QWE456 02', 'KIA', '2022-05-08', 'Maintenance', 'Autoliga'),
  (4, 'ART762 02', 'AUDI', '2019-06-13', 'In use', 'Central Stadion'),
  (5, 'SQL332 08', 'TOYOTA', '2017-04-30', 'Available', 'Taxi Park'),
  (6, 'KSS098 08', 'MERCEDES', '2012-03-03', 'Maintenance', 'Gas Station SINOOIL'),
  (7, 'CDV302 01', 'VOLKSWAGEN', '2015-02-27', 'Available', 'Essentai Mall Parking'),
  (8, 'TRE776 13', 'HAVAL', '2022-09-23', 'In use', 'Almaty Arena'),
  (9, 'JJJ777 01', 'TESLA', '2020-09-04', 'Available', 'Almaty Tower Parking'),
  (10, 'GHH322 08', 'VOLKSWAGEN', '1995-10-24', 'Maintenance', 'Real Service');


INSERT INTO Maintenances (maintenance_id, description, vehicle_id)
VALUES
  (1, 'Refueling the car. Petrol, gas, electric charging, diesel.', 6),
  (2, 'Brake Inspection, repair and replacement Motor, electronics etc.', 10),
  (3, 'Tire Replacement in vehicle, Winter and summer tires. Tire retreading.', 3),
  (4, 'Change of oil and oil filtration and brake pad and fluid maintenance in the car', 1),
  (5, 'Car cleaning, dry cleaning, interior and exterior maintenance', 9);


INSERT INTO Passengers (passenger_id, last_name, first_name, date_of_birth, phone_number, email, TIN)
VALUES
  (1, 'Davis', 'Emily', '1990-04-20', '+77477777701', 'emily.davis@gmail.com', '900420745448'),
  (2, 'Lee', 'David', '1985-09-15', '+77086328845', 'david.lee@gmail.com', '850915825565'),
  (3, 'Wilson', 'Olivia', '1997-02-08', '+77470258801', 'olivia.wilson@gmail.com', '970208865580'),
  (4, 'Andre', 'Fofana', '1998-05-28', '+77770134823', 'andre.fofana@gmail.com', '980528721221'),
  (5, 'Davis', 'Viktoria', '2000-12-12', '+7702838871', 'davis.viktoria@gmail.com', '001212944212'),
  (6, 'Henderson', 'Mark', '2005-04-19', '+770009098812', 'henderson.mark@gmail.com', '050419564783'),
  (7, 'Havier', 'Madison', '1990-06-22', '+77758210945', 'havier.madison@gmail.com', '900622456152'),
  (8, 'Winston', 'Barbara', '2002-03-08', '+77476657479', 'winston.barbara@email.com', '020308575798'),
  (9, 'Daniel', 'Kennedy', '1968-05-21', '+77056767868', 'daniel.kennedy@gmail.com', '680521567438'),
  (10, 'Alex', 'Balde', '2004-01-27', '+77758590321', 'alex.balde@gmail.com', '040127575423');


INSERT INTO Promotions (promotion_id, promotion_code, discount_amount, usage_limits)
VALUES
  (1, 'NEWUSER20', 2000, 2000),
  (2, 'WEEKEND50', 500, 1000),
  (3, 'FREERIDE', 300, 1500),
  (4, 'FIRSTRIP001', 400, 2000),
  (5, 'SUPERTRIP777', 1200, 2000);


INSERT INTO Payments (payment_id, payment_date, payment_amount, payment_method)
VALUES
  (1, '2023-02-10 12:10:00', 1220, 'Credit Card'),
  (2, '2023-02-20 14:20:00', 1180, 'Cash'),
  (3, '2023-01-05 09:45:00', 1330, 'PayPal'),
  (4, '2023-06-28 09:30:00', 1200, 'Credit Card'),
  (5, '2023-07-15 14:50:00', 1330, 'Cash'),
  (6, '2023-03-15 20:55:00', 2110, 'PayPal'),
  (7, '2023-11-07 19:43:00', 1620, 'PayPal'),
  (8, '2023-03-21 18:30:00', 2640, 'Cash'),
  (9, '2023-10-24 17:25:00', 1870, 'Credit Card'),
  (10, '2023-08-25 13:10:00', 2340, 'Cash');


INSERT INTO Feedbacks (feedback_id, driver_comment, passenger_commment, driver_ratings, passengers_loyalty_point)
VALUES
  (1, 'The passenger is very arrogant', 'The driver is careless and there is an odor in the car', 4.5, 4.0),
  (2, 'Great trip', 'Excellent driver', 5.0, 5.0),
  (3, 'Average experience', 'Driver was late', 3.0, 3.5),
  (4, 'Good passenger with a sense of humor', 'Аverage and normal trip', 5.5, 6.0),
  (5, 'The passenger was very nice and left a tip', 'The driver was very polite, the car was clean and the ride was comfortable.', 7.0, 6.5),
  (6, 'The passenger insulted and damaged the body', 'The driver is a very rude boor and blamed me for damaging the body.', 1.0, 1.0),
  (7, 'Best Passenger', 'Best Driver', 7.0, 7.0),
  (8, 'A good passenger is very sociable', 'Very kind driver and good atmosphere and music in the car', 6.0, 6.0),
  (9, 'A very silent and strange passenger', 'Very annoying driver and violates personal space', 2.0, 4.0),
  (10, 'The good passenger seemed very tired', 'The driver did not violate personal space but played music very loudly and did not comply with the request', 2.0, 4.5);


INSERT INTO Emergency_contacts (contact_id, contact_name, contact_number)
VALUES
  (1, 'Police', '102'),
  (2, 'Ambulance', '103'),
  (3, 'Fire department', '101'),
  (4, 'Emergency service', '112');


INSERT INTO Complaints (complaint_id, complaint_date, description, status, passenger_id)
VALUES
  (1, '2023-03-01 13:45:00', 'Driver was rude', 'Resolved', 6),
  (2, '2023-03-02 10:15:00', 'Late arrival', 'Pending', 9),
  (3, '2023-03-03 08:30:00', 'Vehicle condition was poor', 'Open', 3),
  (4, '2023-06-23 21:45:00', 'Uncomfortable trip due to careless driving of the driver', 'Open', 10),
  (5, '2023-12-13 18:50:00', 'Unclean and faulty car', 'Open', 1);


INSERT INTO Payment_status (status_id, status_type, payment_id)
VALUES
  (1, 'Successful', 7),
  (2, 'Pending', 8),
  (3, 'Failed', 4),
  (4, 'Failed', 5),
  (5, 'Pending', 3),
  (6, 'Succesful', 6),
  (7, 'Succesful',9),
  (8, 'Succesful', 10),
  (9, 'Succesful', 2),
  (10, 'Succesful', 1);
  
  
INSERT INTO Maintenances_Type (maintenance_type_id, type_of_sevice, service_cost, maintenance_id)
VALUES
  (1, 'Oil Change', 10000, 4),
  (2, 'Car Repairs', 40000, 2),
  (3, 'Tire Replace', 4000, 3),
  (4, 'Refueling', 20000, 1),
  (5, 'Cleaning',  5000, 5);
 

INSERT INTO Drivers (driver_id, last_name, first_name, date_of_birth, driver_license, phone_number, email, TIN, vehicle_id)
VALUES
  (1, 'Smith', 'John', '1980-05-10', 'DL12345', '+7470759908', 'john.smith@gmail.com', '800510584745', 3),
  (2, 'Johnson', 'Maria', '1985-09-25', 'DL54321', '+77750689987', 'maria.john@gmail.com', '850925447128', 2),
  (3, 'Brown', 'Michael', '1992-03-15', 'DL98765', '+77085687789', 'brown.michael@gmail.com', '920315612847', 1),
  (4, 'Breitueyt', 'Emily', '1995-12-05', 'DL98765', '+77077770514', 'breitueyt.ema@gmail.com', '951205384567', 10),
  (5, 'Wilson', 'James', '1992-07-25', 'DL23456', '+77758945632', 'wilson.jame@gmail.com', '920725211548', 4),
  (6, 'Henderson', 'Mark', '2005-04-19', 'DL88754', '+770009098812', 'henderson.mark@gmail.com', '050419564783', 6),
  (7, 'Havier', 'Madison', '1990-06-22', 'DL25466', '+77758210945', 'havier.madison@gmail.com', '900622456152', 9),
  (8, 'Hall', 'Jessica', '1993-09-10', 'DL43210', '+77024571159', 'hall.jesi@gmail.com', '830910511452', 7),
  (9, 'Adams', 'William', '1987-06-20', 'DL76543', '+77019874157', 'adams.willi@gmail.com', '870620930147', 5),
  (10, 'Martin', 'Olivia', '1991-02-05', 'DL54321', '+77770244871', 'martin.oli@gmail.com', '910205445999', 8);


INSERT INTO Passengers_promotions (promopassenger_id, activation_date, expiration_date, promotion_id, passenger_id)
VALUES
  (1, '2023-01-01 12:00:00', '2023-03-01 12:00:00', 1, 1),
  (2, '2023-07-27 11:30:00', '2023-10-27 11:30:00', 2, 2),
  (3, '2023-10-18 14:15:00', '2023-12-18 14:15:00', 3, 3),
  (4, '2023-06-13 23:00:00', '2023-09-13 23:00:00', 4, 4),
  (5, '2023-09-23 12:15:45', '2023-12-23 12:15:45', 1, 5),
  (6, '2023-08-30 18:35:20', '2023-11-30 18:35:20', 5, 6),
  (7, '2022-12-16 18:00:00', '2023-12-16 18:00:00', 2, 8),
  (8, '2023-09-10 14:00:00', '2023-09-27 14:00:00', 4, 7);
  

INSERT INTO Trips (trip_id, start_location, end_location, start_time, end_time, status, payment_id, vehicle_id, passenger_id, feedback_id)
VALUES
  (1, 'Zhumalieva, 33', 'Makataeva 127/1', '2023-01-05 09:30:00', '2023-01-05 09:45:00', 'Completed', 3, 2, 7, 5),
  (2, 'Kazybek bi, 104', 'Karasay batyr 90/92', '2023-02-10 12:00:00', '2023-02-10 12:10:00', 'Completed', 1, 4, 3, 10),
  (3, 'Zhetysu-1, 30', '8th microdistrict 37/1', '2023-07-15 14:30:00', '2023-07-15 14:50:00', 'Completed', 5, 7, 1, 8),
  (4, '1st microdistrict 81', 'Tole bi, 294', '2023-02-20 14:10:00', '2023-02-20 14:20:00', 'Completed', 2, 9, 4, 7),
  (5, 'Manasa, 34A', 'Makataeva, 45/1', '2023-03-15 20:30:00', '2023-03-15 20:55:00', 'Completed', 6, 10, 8, 4),
  (6, 'Astana microdistrict, 4B', 'Tastak-1 microdistrict, 1B', '2023-10-24 17:00:00', '2023-10-24 17:25:00', 'Completed', 9, 5, 6, 1),
  (7, 'Krylova, 62', 'Abay, 103', '2023-11-07 19:23:00', '2023-11-07 19:43:00', 'Completed', 7, 1, 10, 6),
  (8, 'Gani Muratbayeva, 200', 'Al-Farabi 71/24', '2023-06-28 09:00:00', '2023-06-28 09:30:00', 'Completed', 4, 3, 9, 2),
  (9, 'Yassaui, 87', 'Kazybek bi, 50', '2023-03-21 18:00:00', '2023-03-21 18:30:00', 'Completed', 8, 8, 3, 3),
  (10, 'Zhunisova, 14/15', 'Pushkina 16', '2023-08-25 12:40:00', '2023-08-25 13:10:00', 'Completed', 10, 6, 2, 9);
  
  
INSERT INTO Passenger_emergency (passenemerg_id, incedent_information, contact_id, passenger_id)
VALUES
  (1, 'Passenger lost a bag with valuable items', 1, 1),
  (2, 'Passenger is feeling unwell and requires medical assistance', 2, 2),
  (3, 'Passenger claims the driver is violating traffic rules', 3, 3),
  (4, 'The passenger felt weakness and sharp pain in his heart', 2, 9),
  (5, 'The driver takes the passenger to the wrong address', 4, 7);


INSERT INTO Driver_emergency (driveemerg_id, incedent_information, contact_id, driver_id)
VALUES
  (1, 'Driver is involved in an accident and needs evacuation', 1, 1),
  (2, 'Driver reports a vehicle breakdown', 2, 2),
  (3, 'Driver requires immediate assistance with a passenger feeling unwell', 3, 3),
  (4, 'The driver injured his hand during a sharp turn', 2, 5),
  (5, 'The driver reported the accident', 4, 8);