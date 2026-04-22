-- Lỗi sai:Chưa có đặt tên bí danh cho cột sum -> ko biết gọi gì để tính hàm sum tiếp theo
-- Cách sửa:

SELECT SUM(VIP_Students.total_spent) AS grand_total_vip
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS VIP_Students;