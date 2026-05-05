create database session5_bt1_db;

use session5_bt1_db;

-- Nỗi đau: Marketing báo cáo rằng danh sách đang hiển thị cả những quán ở Quận 1 bị đánh giá rất tệ (rating 2.0 - 3.0), gây phẫn nộ cho khách hàng VIP.
-- nguyên nhân dẫn đến tình trạng này là sai về thứ tự ưu tiên của toán tử
-- toán tử and sẽ xử lí trước toán tử or 
-- sẽ có trường hợp nó sẽ lấy quận 3 rồi sẽ so sánh or với quận 1 chứ không phải 4.0 với quận 1 rồi dẫn đến sai
-- cần thêm dấu ngoặc đơn để gom phần quận 1 và quận 3 lại để đúng yêu cầu bài toán 

-- câu lệnh viết lại như sau
select restaurant_name, address, rating
from Restaurants
where district='Quận 1' or district='Quận 3' and rating > 4.0;