USE BD_HOSHOVSKA;
GO

INSERT INTO Clients (first_name, surname, birth_date, gender, phone, email, address, photo, medical_restrictions, training_program, progress, results)
VALUES
('Anna', 'Koval', '1998-04-15', 'Female', '380501112233', 'anna@gmail.com', 'Ivano-Frankivsk, Center 12', NULL, NULL, 'Yoga, Cardio', 'Good progress', 'Lost 3kg'),
('Roman', 'Petrenko', '1990-09-02', 'Male', '380501234567', 'roman.p@gmail.com', 'Ivano-Frankivsk, Nezalezhnosti 40', NULL, 'Knee injury', 'Strength training', 'Stable', 'Bench +15kg'),
('Olha', 'Melnyk', '2001-01-25', 'Female', '380502223344', 'olha.m@gmail.com', 'Ivano-Frankivsk, Pasichna 7', NULL, NULL, 'Pilates', 'Improving', 'Flexibility increased'),
('Taras', 'Hrytsak', '1987-11-11', 'Male', '380503334455', 'taras.h@gmail.com', 'Ivano-Frankivsk, Vovchynetska 55', NULL, NULL, 'CrossFit', 'Strong', 'High endurance'),
('Test', 'User', '2006-11-11', 'Male', '380503334465', 'test.h@gmail.com', 'Ivano-Frankivsk, Vovchynetska 52', NULL, NULL, 'Yoga', 'Strong', 'High endurance');
GO

INSERT INTO Staff (first_name, surname, position, qualification, specialization, work_schedule, salary, phone, email)
VALUES
('Ihor', 'Danylko', 'Trainer', 'Master Trainer', 'CrossFit', 'Mon-Fri 09:00-17:00', 18000, '380675551122', 'ihor.d@fc.com'),
('Marta', 'Ivanchuk', 'Yoga Instructor', 'Certified Yoga Coach', 'Hatha Yoga', 'Tue-Sat 10:00-18:00', 15000, '380673331199', 'marta.i@fc.com'),
('Andriy', 'Stets', 'Trainer', 'Fitness Coach', 'Strength Training', 'Mon-Fri 12:00-20:00', 17000, '380979988776', 'andriy.s@fc.com'),
('Sofia', 'Kryvonis', 'Pilates Instructor', 'Pilates Pro Level 2', 'Pilates', 'Wed-Sun 09:00-17:00', 16000, '380631112244', 'sofia.k@fc.com');
GO

INSERT INTO Halls (name, capacity, type)
VALUES
('Main Gym', 30, 'Strength'),
('Yoga Studio', 15, 'Yoga'),
('Cardio Zone', 20, 'Cardio'),
('Pilates Room', 12, 'Pilates');
GO

INSERT INTO Equipment (hall_id, name, condition, purchase_date, last_service_date, notes)
VALUES
(1, 'Treadmill', 'Good', '2023-01-10', '2024-02-01', 'Needs belt lubrication'),
(1, 'Bench Press', 'Excellent', '2022-10-05', '2024-01-15', NULL),
(2, 'Yoga Mats', 'Good', '2023-03-20', '2024-03-01', 'Replaced 3 mats'),
(3, 'Elliptical Machine', 'Fair', '2021-06-15', '2024-02-10', 'Slight squeaking noise');
GO

INSERT INTO Services (name, description, duration_minutes, price, type)
VALUES
('Personal Training', 'One-on-one strength training session', 60, 450, 'Training'),
('Yoga Class', 'Group yoga with instructor', 75, 300, 'Yoga'),
('Pilates Session', 'Pilates group training', 60, 320, 'Pilates'),
('Cardio Workout', 'Intensive cardio group class', 45, 250, 'Cardio');
GO

INSERT INTO Memberships (client_id, type, start_date, end_date, duration, conditions, available_services, price)
VALUES
(1, 'Monthly', '2024-01-01', '2024-01-31', '1 month', NULL, 'Gym, Cardio, Yoga', 1200),
(2, 'Quarterly', '2024-02-01', '2024-04-30', '3 months', NULL, 'Gym, CrossFit', 3200),
(3, 'Monthly', '2024-03-01', '2024-03-31', '1 month', NULL, 'Pilates, Yoga', 1400),
(4, 'Annual', '2024-01-01', '2024-12-31', '12 months', NULL, 'All Services', 12000);
GO

INSERT INTO Schedule (date, start_time, duration_minutes, activity_type, trainer_id, hall_id, available_slots)
VALUES
('2024-03-15', '10:00', 60, 'Yoga Class', 2, 2, 10),
('2024-03-15', '12:00', 45, 'Cardio Workout', 1, 3, 15),
('2024-03-16', '09:00', 60, 'Pilates Session', 4, 4, 8),
('2024-03-16', '14:00', 60, 'Strength Training', 3, 1, 12);
GO

INSERT INTO Finance (client_id, staff_id, equipment_id, service_id, operation_type, description, amount, payment_method, payment_status, created_at, updated_at, paid_at)
VALUES
(1, 2, NULL, 2, 'Payment', 'Paid for yoga class', 300, 'Card', 'Paid', GETDATE(), NULL, GETDATE()),
(2, 1, NULL, 1, 'Payment', 'Personal training session', 450, 'Cash', 'Paid', GETDATE(), NULL, GETDATE()),
(3, NULL, 3, NULL, 'Maintenance', 'Replaced yoga mats', 800, 'Bank Transfer', 'Paid', GETDATE(), NULL, GETDATE()),
(4, 3, NULL, 4, 'Payment', 'Cardio workout fee', 250, 'Card', 'Paid', GETDATE(), NULL, GETDATE());
GO

PRINT '===== CLIENTS =====';
SELECT * FROM Clients;
PRINT ' ';

PRINT '===== STAFF =====';
SELECT * FROM Staff;
PRINT ' ';

PRINT '===== SERVICES =====';
SELECT * FROM Services;
PRINT ' ';

PRINT '===== MEMBERSHIPS =====';
SELECT * FROM Memberships;
PRINT ' ';

PRINT '===== HALLS =====';
SELECT * FROM Halls;
PRINT ' ';

PRINT '===== EQUIPMENT =====';
SELECT * FROM Equipment;
PRINT ' ';

PRINT '===== SCHEDULE =====';
SELECT * FROM Schedule;
PRINT ' ';

PRINT '===== FINANCE =====';
SELECT * FROM Finance;
PRINT ' ';
GO