CREATE DATABASE order_management;
USE order_management;

CREATE TABLE IF NOT EXISTS Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    status VARCHAR(20),
    reason VARCHAR(50) 
);

INSERT INTO Orders (customer_name, status, reason) VALUES
('Nguyễn Văn A', 'FAILED', 'KHACH_HUY'),
('Trần Thị B', 'FAILED', 'QUAN_NGHI_LE'),
('Lê Văn C', 'SUCCESS', NULL),
('Phạm Văn D', 'FAILED', 'KHONG_CO_TAI_XE'),
('Hoàng Thị E', 'FAILED', 'BOM_HANG'),
('Đặng Văn F', 'FAILED', 'LY_DO_KHAC');

SELECT * 
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_NGHI_LE', 'KHONG_CO_TAI_XE', 'BOM_HANG');

/* Nếu sử dụng OR thì phần WHERE sẽ dài dòng vì rẽ đặt nhiều đk OR  của phần lý do hủy đơn nên sử dụng IN sẽ là nhanh gọn nhất
*/