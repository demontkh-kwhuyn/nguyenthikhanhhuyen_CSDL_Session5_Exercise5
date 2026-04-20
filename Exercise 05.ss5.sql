/*
Giải pháp kiến trúc
Để chủ động rẽ nhánh logic và tạo cột ảo ngay trong lúc truy vấn, 
công cụ mạnh mẽ nhất trong SQL là biểu thức CASE WHEN.
Cơ chế: Nó hoạt động tương tự như cấu trúc if-else trong lập trình.
Cột ảo: Bằng cách sử dụng CASE ... END AS Xep_Hang,
 SQL sẽ tính toán giá trị dựa trên điều kiện thực tế của từng dòng và
 hiển thị kết quả vào một cột mới mà không làm thay đổi dữ liệu gốc trong bảng.
 
 Xử lý ngoại lệ (Bẫy dữ liệu NULL)
Dữ liệu NULL không phải là số 0, nó đại diện cho trạng thái "chưa xác định". 
Nếu không xử lý, các phép so sánh toán học (như total_orders > 500) 
có thể trả về kết quả không mong muốn hoặc bỏ sót khách hàng này.
Luồng bắt dữ liệu:
Cách 1 (Ưu tiên): Sử dụng hàm COALESCE(total_orders, 0). 
Hàm này sẽ kiểm tra, nếu gặp NULL nó sẽ tự động coi là 0 trước khi đưa vào so sánh.
Cách 2: Đưa điều kiện WHEN total_orders IS NULL lên đầu tiên 
trong khối CASE để gắn nhãn 'Bạc' ngay lập tức.
*/
SELECT 
    customer_name, 
    CASE 
        WHEN COALESCE(total_orders, 0) > 500 THEN 'Kim Cương'
        WHEN COALESCE(total_orders, 0) BETWEEN 100 AND 500 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;
