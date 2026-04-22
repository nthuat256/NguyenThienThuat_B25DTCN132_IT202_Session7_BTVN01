-- Dấu "=" chỉ dùng khi subquery trả về 1 giá trị duy nhất
-- Nếu subquery trả về nhiều dòng sẽ bị lỗi
-- Bài này cần tìm:
-- "price trùng với BẤT KỲ giá nào của instructor_id = 5"
-- nên dùng IN (kiểm tra thuộc danh sách)

SELECT title, price
FROM courses
WHERE price IN (
    SELECT price
    FROM courses
    WHERE instructor_id = 5
);
