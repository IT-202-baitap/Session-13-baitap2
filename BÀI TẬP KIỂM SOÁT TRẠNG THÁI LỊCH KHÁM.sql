-- Phần A
UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;

-- Phần B 
DROP TRIGGER IF EXISTS PreventStatusRevert;
DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN

    IF OLD.status = 'Completed' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Khong duoc phep thao tac tren lich kham da Completed!';

    END IF;

END //

DELIMITER ;