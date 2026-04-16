-- BTVN2
/*
- Lỗi 1: Thiếu nháy đơn (') trong phần giá trị của cột ShipperName
Dấu nháy đơn ở trước chữ Giao bị thiếu hoặc đặt sai vị trí, khiến SQL hiểu lầm toàn bộ phần văn bản phía
sau là một khối lỗi cú pháp. Dữ liệu kiểu chuỗi (VARCHAR) bắt buộc phải nằm trong cặp nháy đơn đối xứng.

- Lỗi 2: Dữ liệu bị trống (NULL)
Bảng SHIPPERS có 3 cột (ShipperID, ShipperName, Phone). Mặc dù ShipperID tự tăng, nhưng khi viết
INSERT INTO SHIPPERS VALUES ('Viettel Post'), SQL sẽ cố gắng đưa 'Viettel Post' vào cột thứ hai (ShipperName)
và vì bạn không cung cấp giá trị cho cột thứ ba (Phone), hệ thống sẽ để cột đó là NULL .Điều này dẫn đến việc 
mất thông tin liên lạc của đối tác.
*/

CREATE TABLE SHIPPERS (
	ShipperID INT auto_increment PRIMARY KEY ,
	ShipperName VARCHAR(255),
	Phone VARCHAR(20)

);

INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Giao Hang Nhanh', '0901234567' );

INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Viettel Post', '0901234568');