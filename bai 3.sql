-- Với tư cách là một Tech Lead thì bạn B chiến thắng vì NOT EXISTS sẽ dừng ngay lập tức và trả về false chỉ cần tìm thấy 1 dòng trong Payments, không cần quét hết như NOT IN
SELECT s.name, s.email FROM Students s
WHERE NOT EXISTS (SELECT 1 FROM Payments p WHERE p.student_id = s.id AND YEAR(p.payment_date) = '2024')