USE BD_HOSHOVSKA;
GO

PRINT '===== CLIENTS =====';
SELECT client_id,
       first_name,
       surname,
       birth_date,
       gender,
       phone,
       email,
       address,
       progress,
       results
FROM Clients
ORDER BY client_id;
PRINT ' ';
GO

PRINT '===== STAFF =====';
SELECT staff_id,
       first_name,
       surname,
       position,
       specialization,
       work_schedule,
       salary,
       phone,
       email
FROM Staff
ORDER BY staff_id;
PRINT ' ';
GO

PRINT '===== HALLS =====';
SELECT hall_id,
       name,
       capacity,
       type
FROM Halls
ORDER BY hall_id;
PRINT ' ';
GO

PRINT '===== EQUIPMENT =====';
SELECT e.equipment_id,
       e.name AS equipment_name,
       e.condition,
       e.purchase_date,
       e.last_service_date,
       e.notes,
       h.name AS hall_name
FROM Equipment e
JOIN Halls h ON e.hall_id = h.hall_id
ORDER BY e.equipment_id;
PRINT ' ';
GO

PRINT '===== SERVICES =====';
SELECT service_id,
       name,
       description,
       duration_minutes,
       price,
       type
FROM Services
ORDER BY service_id;
PRINT ' ';
GO

PRINT '===== MEMBERSHIPS =====';
SELECT m.membership_id,
       c.first_name + ' ' + c.surname AS client_name,
       m.type,
       m.start_date,
       m.end_date,
       m.duration,
       m.available_services,
       m.price
FROM Memberships m
JOIN Clients c ON m.client_id = c.client_id
ORDER BY m.membership_id;
PRINT ' ';
GO

PRINT '===== SCHEDULE =====';
SELECT s.schedule_id,
       s.date,
       s.start_time,
       s.duration_minutes,
       s.activity_type,
       st.first_name + ' ' + st.surname AS trainer_name,
       h.name AS hall_name,
       s.available_slots
FROM Schedule s
JOIN Staff st ON s.trainer_id = st.staff_id
JOIN Halls h ON s.hall_id = h.hall_id
ORDER BY s.date, s.start_time;
PRINT ' ';
GO

PRINT '===== FINANCE =====';
SELECT f.finance_id,
       c.first_name + ' ' + c.surname AS client_name,
       st.first_name + ' ' + st.surname AS staff_name,
       eq.name AS equipment_name,
       srv.name AS service_name,
       f.operation_type,
       f.description,
       f.amount,
       f.payment_method,
       f.payment_status,
       f.created_at,
       f.paid_at
FROM Finance f
LEFT JOIN Clients c ON f.client_id = c.client_id
LEFT JOIN Staff st ON f.staff_id = st.staff_id
LEFT JOIN Equipment eq ON f.equipment_id = eq.equipment_id
LEFT JOIN Services srv ON f.service_id = srv.service_id
ORDER BY f.finance_id;
PRINT ' ';
GO