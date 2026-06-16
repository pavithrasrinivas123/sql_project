SHOW FUNCTION STATUS WHERE name = 'Total_Cost';

DELIMITER $$

CREATE FUNCTION Total_Cost(
    From_Date DATETIME, 
    Return_Date DATETIME, 
    Actual_Return_Date DATETIME, 
    category_name VARCHAR(255)
) 
RETURNS DOUBLE
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE cost DOUBLE;

    -- Example: Calculate cost based on the rental period and category
    IF category_name = 'Economy' THEN
        SET cost = DATEDIFF(Actual_Return_Date, From_Date) * 50;  -- Example pricing for Economy category
    ELSEIF category_name = 'Luxury' THEN
        SET cost = DATEDIFF(Actual_Return_Date, From_Date) * 100;  -- Example pricing for Luxury category
    ELSE
        SET cost = DATEDIFF(Actual_Return_Date, From_Date) * 75;  -- Default pricing
    END IF;

    RETURN cost;
END $$

DELIMITER ;
CREATE VIEW BookingAmount AS
SELECT b.Booking_ID AS Booking_ID,
       Total_Cost(b.From_Date, b.Return_Date, b.Actual_Return_Date, cat.category_name) AS Amount
FROM ((booking_details AS b
       INNER JOIN car_detail AS car ON b.Car_Reg_No = car.Registration_No)
       INNER JOIN car_category AS cat ON car.Category = cat.category_name);


UPDATE booking_details AS b
INNER JOIN BookingAmount AS b1 ON b.Booking_ID = b1.Booking_ID
SET b.Amount = b1.Amount;

DROP TRIGGER IF EXISTS booking_done;
DELIMITER $$

CREATE TRIGGER booking_done
AFTER INSERT ON booking_details
FOR EACH ROW
BEGIN
   UPDATE car_detail
   SET Availability = 0
   WHERE Registration_No = NEW.Car_Reg_No;
END $$

DELIMITER ;

INSERT INTO booking_details (Customer_ID, From_Date, Return_Date, Amount, Actual_Return_Date, Pickup_Location, Drop_Location, Insurance, Car_Reg_No, Payment_ID)
VALUES (5005, "2022-11-14", "2022-11-20 9:00", 0, "2022-11-20 9:00", 6000, 6003, 7001, "UI1289", 8000);


DELIMITER $$

CREATE PROCEDURE Update_Payment()
BEGIN
   DECLARE done INT DEFAULT 0;
   DECLARE Amt DOUBLE;
   DECLARE pay_id INT;
   DECLARE booking_cursor CURSOR FOR
      SELECT Amount, Payment_ID FROM booking_details;
   DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

   OPEN booking_cursor;

   label: LOOP
      FETCH booking_cursor INTO Amt, pay_id;
      UPDATE Payment
      SET Total_Amount = Amt
      WHERE Payment_ID = pay_id;
      IF done = 1 THEN
         LEAVE label;
      END IF;
   END LOOP;

   CLOSE booking_cursor;
END $$

DELIMITER ;
