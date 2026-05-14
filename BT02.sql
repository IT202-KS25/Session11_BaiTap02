DELIMITER //
CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN

        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;

END //

DELIMITER ;

-- Procedure hiện tại cộng trực tiếp: "stock_quantity = stock_quantity + p_quantity" Nếu p_quantity là số âm thì phép cộng sẽ biến thành trừ kho, trong khi hệ thống không hề kiểm tra dữ liệu đầu vào có hợp lệ hay không.

DROP PROCEDURE IF EXISTS AddInventory;
DELIMITER //
CREATE PROCEDURE AddInventory(
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN

    IF p_quantity > 0 THEN
		UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    END IF;

END //

DELIMITER ;