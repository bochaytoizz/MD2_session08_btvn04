USE  session08_DB;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY, -- mã đơn hàng
    total_amount DECIMAL(12,2) NOT NULL       -- tổng tiền
);

INSERT INTO orders (total_amount)
VALUES
(3000000.00),
(5000000.00),
(8000000.00);

	DELIMITER $$
	create procedure sp_check_order_value( in total_in DECIMAL(12,2))
	begin 
		  declare order_rank varchar(255);
		  if total_in >= 5000000 THEN
		         SET order_rank = 'đơn hàng giá trị cao';
		   else 
		         SET order_rank = 'đơn hàng bình thường';
	       end if;
	      select order_rank;
	      end $$
	DELIMITER ;
    
    call sp_check_order_value(70000000);