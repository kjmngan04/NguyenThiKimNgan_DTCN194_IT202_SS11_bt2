delimiter //
create procedure AddInventory(in p_item_id int, in p_quantity int)
begin
update Inventory
set stock_quantity = stock_quantity + p_quantity
where item_id = p_item_id;
end //
delimiter ;

CALL AddInventory(10, -5);
-- lỗi vì trên kia stock_quantity là tổng nhưng có -5 thì lại thành hiệu

drop procedure AddInventory;

delimiter //
create procedure AddInventory(in p_item_id int, in p_quantity int)
begin
if p_quantity > 0 then
update Inventory
set stock_quantity = stock_quantity + p_quantity
where item_id = p_item_id;
end if;
end //
delimiter ;
