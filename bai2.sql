DROP TABLE IF EXISTS Patients;
CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(15),
    Age INT,
    Address VARCHAR(255)
);

DELIMITER //

CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('Patient ', i),
            CONCAT('09', LPAD(i, 8, '0')),
            FLOOR(18 + RAND()*60),
            'Ho Chi Minh City'
        );

        SET i = i + 1;
    END WHILE;

END //

DELIMITER ;

CALL SeedPatients();

SELECT * 
FROM Patients
WHERE Phone = '0900000123';