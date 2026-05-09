DELIMITER //
CREATE TRIGGER trg_PreventDoubleBooking_Insert

BEFORE INSERT ON Appointments

FOR EACH ROW

BEGIN
    IF EXISTS (
        SELECT 1
        FROM Appointments
        WHERE doctor_id = NEW.doctor_id 
		AND appointment_date = NEW.appointment_date
		AND status != 'Cancelled'
    ) THEN
        SET NEW.appointment_date = 'Lỗi: Bác sĩ đã kẹt lịch khám vào khung giờ này!';
    END IF;
END //
DELIMITER ;


DELIMITER //
CREATE TRIGGER trg_PreventDoubleBooking_Update

BEFORE UPDATE ON Appointments

FOR EACH ROW

BEGIN
    IF EXISTS (
        SELECT 1
        FROM Appointments
        WHERE doctor_id = NEW.doctor_id 
		AND appointment_date = NEW.appointment_date
		AND status != 'Cancelled'
		AND appointment_id != NEW.appointment_id 
    ) THEN
        SET NEW.appointment_date = 'Lỗi: Bác sĩ đã kẹt lịch khám vào khung giờ này!';
    END IF;
END //
DELIMITER ;


INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status)
VALUES (10, 5, '2026-06-15 08:00:00', 'Pending');

INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status)
VALUES (11, 5, '2026-06-15 08:00:00', 'Pending');

UPDATE Appointments SET status = 'Cancelled' WHERE appointment_id = 100;

INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status)
VALUES (12, 5, '2026-06-15 08:00:00', 'Pending');

UPDATE Appointments 
SET status = 'Completed' 
WHERE doctor_id = 5 AND appointment_date = '2026-06-15 08:00:00' AND status = 'Pending';