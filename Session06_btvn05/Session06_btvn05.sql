CREATE DATABASE Session06_btvn05;
USE Session06_btvn05;
CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    room_id INT,
    status VARCHAR(20),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);
INSERT INTO Rooms VALUES
(1, 'Phòng VIP 1'),
(2, 'Phòng VIP 2'),
(3, 'Phòng Thường 1'),
(4, 'Phòng Thường 2'),
(5, 'Phòng Tổng Thống');
INSERT INTO Bookings VALUES
(1, 1, 'COMPLETED'),
(2, 1, 'CANCELLED'),
(3, 2, 'COMPLETED'),
(4, 3, 'COMPLETED'),
(5, NULL, 'COMPLETED');
-- test sai not in
SELECT room_id, room_name
FROM Rooms
WHERE room_id NOT IN (
    SELECT room_id FROM Bookings
);
/*giải thích bằng toán học:
	ví dụ như em có tập hợp S = {1,2,NULL}
	Sự xuất hiện của NULL trong tập làm cho mệnh đề x != NULL
    không thể xác định (UNKNOWN), khiến toàn bộ phép hội (AND) trở thành UNKNOWN. Do đó, điều kiện x không thuộc S 
    sẽ không bao giờ đúng với mọi x, dấn đến kết quả rỗng
/
S không bao giờ đúng với mọi x, dẫn đến tập kết quả rỗng.
*/
/*
Giữ toàn bộ Rooms
Nối với Bookings
Phòng nào không match thì NULL
Lọc NULL thì ra phòng chết
*/
-- Sửa
SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;