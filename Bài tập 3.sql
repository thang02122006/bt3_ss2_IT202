CREATE TABLE CUSTOMERS(
	CustomersID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    Age INT
);
/*
-em nghĩ là Email không được để trống vì khi hệ thống gửi email mà người dùng 
không nhập email sẽ gặp NULL  nên dễ bị crash
- AGE thiếu check vì tuổi phải lớn hơn 0 và không được để trống
-thiếu auto_increment vì dễ bị trùng 
*/
-- sửa bằng ALTER TABLE
CREATE TABLE CUSTOMERS(
	CustomersID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    Age INT
);
ALTER TABLE CUSTOMERS
MODIFY CustomersID INT AUTO_INCREMENT PRIMARY KEY;-- MODIFY ĐI KÈM VỚI ALTER TABLE ĐỂ SỬA CỘT CÒN ADD ĐỂ THÊM
ALTER TABLE CUSTOMERS
MODIFY FullName VARCHAR(100) NOT NULL;
ALTER TABLE CUSTOMERS
MODIFY Email VARCHAR(100) NOT NULL;
ALTER TABLE CUSTOMERS
MODIFY Age INT NOT NULL;
ALTER TABLE CUSTOMERS
ADD CONSTRAINT checks_age CHECK (Age > 0);


