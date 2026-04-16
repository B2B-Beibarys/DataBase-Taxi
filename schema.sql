-- Database: Taxi

-- DROP DATABASE IF EXISTS "Taxi";

CREATE DATABASE "Taxi"
    WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'Russian_Kazakhstan.1251'
    LC_CTYPE = 'Russian_Kazakhstan.1251'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1
    IS_TEMPLATE = False;
	
	CREATE TABLE Vehicles(
	vehicle_id int PRIMARY KEY,
	vehicle_number varchar (30) NOT NULL,
	model varchar (80) NOT NULL,
	vehicle_year date NOT NULL,
	status varchar (80) NOT NULL,
	current_location text NOT NULL
	);
	
	CREATE TABLE Maintenances(
	maintenance_id int PRIMARY KEY,
	description text NOT NULL,
	vehicle_id int,
	FOREIGN KEY (vehicle_id) REFERENCES Vehicles (vehicle_id)
	);
	
	CREATE TABLE Passengers(
	passenger_id int PRIMARY KEY,
	last_name varchar (80) NOT NULL,
	first_name varchar (80) NOT NULL,
	date_of_birth date NOT NULL,
	phone_number varchar (50) NOT NULL,
	email varchar (80) NULL,
	TIN varchar (12) UNIQUE
	);
	
	CREATE TABLE Promotions(
	promotion_id int PRIMARY KEY,
	promotion_code varchar NOT NULL,
	discount_amount int NOT NULL,
	usage_limits int CHECK(usage_limits <= 2000)	
	);
	
	CREATE TABLE Payments(
	payment_id int PRIMARY KEY,
	payment_date timestamp NOT NULL,
	payment_amount int NOT NULL,
	payment_method text NOT NULL
	);
	
	CREATE TABLE Feedbacks(
	feedback_id int PRIMARY KEY,
	driver_comment text NULL,
	passenger_commment text NULL,
	driver_ratings real CHECK (driver_ratings <= 7),
	passengers_loyalty_point real CHECK (passengers_loyalty_point <= 7)
	);
	
	CREATE TABLE Emergency_contacts(
	contact_id int PRIMARY KEY,
	contact_name varchar (80) NOT NULL,
	contact_number varchar (50) NOT NULL
 	);
	
	CREATE TABLE Complaints(
	complaint_id int PRIMARY KEY,
	complaint_date timestamp NOT NULL,
	description text NOT NULL,
	status varchar (80) NOT NULL,
	passenger_id int,
	FOREIGN KEY (passenger_id) REFERENCES Passengers (passenger_id)
	);
	
	CREATE TABLE Payment_status(
	status_id int PRIMARY KEY,
	status_type varchar (50) NOT NULL,
	payment_id int,
	FOREIGN KEY (payment_id) REFERENCES Payments (payment_id)
	);
	
	CREATE TABLE Maintenances_Type( 
	maintenance_type_id int PRIMARY KEY,
	type_of_sevice varchar (200) NOT NULL,
	service_cost real NOT NULL,
	maintenance_id int,
	FOREIGN KEY (maintenance_id) REFERENCES Maintenances(maintenance_id)
	);
	
	CREATE TABLE Drivers(
	driver_id int PRIMARY KEY,
	last_name varchar (80) NOT NULL,
	first_name varchar (80) NOT NULL,
	date_of_birth date NOT NULL,
	driver_license text NOT NULL,
	phone_number varchar (30) NOT NULL,
	email varchar (50) NULL,
	TIN varchar (12) UNIQUE,
	vehicle_id int,
	FOREIGN KEY (vehicle_id) REFERENCES Vehicles (vehicle_id)
	);
	
	CREATE TABLE Passengers_promotions(
	promopassenger_id int PRIMARY KEY,
	activation_date timestamp NOT NULL,
	expiration_date timestamp NOT NULL,
	promotion_id int,
	passenger_id int,
	FOREIGN KEY (promotion_id) REFERENCES Promotions (promotion_id),
	FOREIGN KEY (passenger_id) REFERENCES Passengers (passenger_id)
	);
	
	CREATE TABLE Trips (
	trip_id int PRIMARY KEY,
	start_location text NOT NULL,
	end_location text NOT NULL,
	start_time timestamp NOT NULL,
	end_time timestamp NOT NULL,
	status varchar (80) NOT NULL,
	payment_id int,
	vehicle_id int,
	passenger_id int,
	feedback_id int,
	FOREIGN KEY (payment_id) REFERENCES Payments (payment_id),
	FOREIGN KEY (vehicle_id) REFERENCES Vehicles (vehicle_id),
	FOREIGN KEY (passenger_id) REFERENCES Passengers (passenger_id),
	FOREIGN KEY (feedback_id) REFERENCES Feedbacks (feedback_id)
	);
	
	CREATE TABLE Passenger_emergency (
	passenemerg_id int PRIMARY KEY,
	incedent_information text NOT NULL,
	contact_id int,
	passenger_id int,
	FOREIGN KEY (contact_id) REFERENCES Emergency_contacts (contact_id),
	FOREIGN KEY (passenger_id) REFERENCES Passengers (passenger_id)
	);
	
	CREATE TABLE Driver_emergency (
	driveemerg_id int PRIMARY KEY,
	incedent_information text NOT NULL,
	contact_id int,
	driver_id int,
	FOREIGN KEY (contact_id) REFERENCES Emergency_contacts (contact_id),
	FOREIGN KEY (driver_id) REFERENCES Drivers (driver_id)
	);

