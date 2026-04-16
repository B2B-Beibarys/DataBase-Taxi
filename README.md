# DataBase-Taxi
### Core Entities
1. Passengers - passenger_id(PK), last_name, first_name, date_of_birth, contact_number, email, TIN;
2. Drivers - driver_id(PK), last_name, first_name, date_of_birth, driver_license, contact_number, email, TIN, vehicle_id(FK);
3. Vehicles - vehicle_id(PK), vehicle_numeber, model, vehicle_year, status, current_location;
4. Trips - trip_id(PK), start_location, end_location, start_time, end_time, status, payment_id(PK), vehicle_id(PK), passenger_id(PK), feedback_id(PK);
5. Payments - payment_id(PK), payment_date, payment_amount, payment_method, payment_status;
