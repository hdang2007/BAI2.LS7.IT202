/*
Kiến trúc dữ liệu — “Derived Table” là gì?
Trong SQL, một Subquery xuất hiện bên trong mệnh đề FROM được gọi là Derived Table (bảng dẫn xuất).
Ví dụ:
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
)
Kết quả của Subquery này tạo ra một bảng tạm thời gồm:
student_id	total_spent
1	12000000
2	15000000
3	8000000
Vì sao SQL bắt buộc phải có Alias?
Một Derived Table hoạt động giống như một bảng thật trong mệnh đề FROM.
Mà mọi bảng trong FROM đều cần:
tên định danh
để SQL Engine tham chiếu dữ liệu
phục vụ JOIN, WHERE, GROUP BY, SELECT…
Nếu không đặt Alias, MySQL không biết phải gọi bảng tạm đó là gì nên báo lỗi:
Every derived table must have its own alias
Nói đơn giản:
Subquery trong FROM = một bảng tạm
bảng tạm thì bắt buộc phải có tên.
*/

SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;