SELECT 
    Ten_Khach_Hang,
    CASE 
        -- Bắt bẫy NULL trước tiên: Nếu chưa có đơn nào, mặc định xếp hạng Bạc
        WHEN total_orders IS NULL THEN 'Bạc' 
        
        -- Rẽ nhánh các mốc dữ liệu bình thường
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders >= 100 THEN 'Vàng' -- Không cần viết "AND <= 500" vì mức > 500 đã bị chặn ở trên
        ELSE 'Bạc' -- Bắt trọn các trường hợp còn lại (< 100)
    END AS Xep_Hang
FROM Users;