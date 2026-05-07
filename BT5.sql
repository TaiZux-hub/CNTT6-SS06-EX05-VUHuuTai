-- =====================================================
-- BAI TOAN:
-- Tim cac phong khach san ton tai trong Rooms
-- nhung chua tung duoc dat trong Bookings
-- =====================================================


/*
=====================================================
1. BAY LOGIC: NOT IN + NULL
=====================================================

Truy van nguy hiem:

SELECT room_id, room_name
FROM Rooms
WHERE room_id NOT IN (
    SELECT room_id
    FROM Bookings
);

Tai sao nguy hiem?

Neu trong Bookings co chi 1 dong:

room_id = NULL

thi Subquery se tra ve:

(101, 102, NULL)

Khi MySQL kiem tra:

room_id NOT IN (101, 102, NULL)

No se bien thanh:

room_id != 101
AND room_id != 102
AND room_id != NULL

Van de:

Moi phep so sanh voi NULL deu tra ve UNKNOWN.

Vi du:

5 != NULL

=> UNKNOWN

Trong SQL:

TRUE AND TRUE AND UNKNOWN

=> UNKNOWN

Ma WHERE chi chap nhan TRUE.

=> Toan bo du lieu bi loai.
=> Ket qua co the bang 0 dong.

Do do:
NOT IN rat nguy hiem neu Subquery co NULL.
*/


/*
=====================================================
2. GIAI PHAP AN TOAN
=====================================================

Co 2 cach:

CACH 1:
Loai NULL trong Subquery

WHERE room_id NOT IN (
    SELECT room_id
    FROM Bookings
    WHERE room_id IS NOT NULL
)

CACH 2 (TOT NHAT):
Dung LEFT JOIN + IS NULL

Ly do:
- De doc
- An toan voi NULL
- Thuong toi uu hon tren he thong lon
- Duoc dung pho bien trong production
*/


/*
=====================================================
3. CODE AN TOAN VA TOI UU NHAT
=====================================================
*/

SELECT r.room_id,
       r.room_name
FROM Rooms r
LEFT JOIN Bookings b
       ON r.room_id = b.room_id
WHERE b.room_id IS NULL;


/*
=====================================================
4. GIAI THICH HOAT DONG
=====================================================

B1:
LEFT JOIN lay toan bo phong trong Rooms.

B2:
Neu phong da tung duoc dat
=> tim thay room_id ben Bookings.

B3:
Neu phong chua tung duoc dat
=> cot b.room_id se = NULL.

B4:
WHERE b.room_id IS NULL
=> giu lai cac phong khong co booking.

KET QUA:
Danh sach "Phong Chet"
(chua tung duoc dat lan nao).
*/


/*
=====================================================
5. VI DU
=====================================================

Rooms

room_id | room_name
--------------------
R01     | Deluxe
R02     | Standard
R03     | VIP

Bookings

booking_id | room_id
---------------------
B01        | R01
B02        | R01

KET QUA:

room_id | room_name
--------------------
R02     | Standard
R03     | VIP

Vi:
- R01 da tung duoc dat
- R02 va R03 chua tung xuat hien trong Bookings
*/