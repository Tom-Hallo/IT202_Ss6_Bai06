SELECT u.user_name, h.star_rating, SUM(b.total_price) AS total_spent
FROM Bookings b
JOIN Users u ON b.user_id = u.user_id
JOIN Hotels h ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED' AND b.total_price > 0
GROUP BY u.user_id, u.user_name, h.star_rating
HAVING SUM(b.total_price) > 50000000
ORDER BY h.star_rating DESC, total_spent DESC;



-- Users -> u || Bookings -> b || Hotels -> h
-- Data Flow & Grouping:
-- JOIN Bookings → Users → Hotels
-- GROUP BY u.user_id, u.user_name, h.star_rating
-- → Mỗi nhóm = 1 user + 1 hạng sao
-- → 1 user có thể xuất hiện nhiều dòng (4⭐, 5⭐ riêng biệt)

-- Chống bẫy dữ liệu âm:
-- Dùng WHERE để lọc sớm: b.total_price > 0
-- → Loại bỏ dữ liệu rác trước khi GROUP BY
-- → Tối ưu hiệu năng và đảm bảo SUM chính xác