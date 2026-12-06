# Phần thực hiện của Chăm H Ban Mai (Nhóm trưởng)

- **Đề tài:** Hệ thống Quản lý Cửa hàng Điện thoại - Nhóm 6
- **Vai trò:** Nhóm trưởng

## 1. Khảo sát yêu cầu thực tế (Bài 1)
- Khảo sát thực tế cách quản lý bán hàng, tồn kho và bảo hành tại các cửa hàng điện thoại nhỏ.
- Chỉ ra các bất cập khi ghi chép thủ công: khó kiểm soát thiết bị theo từng mã số IMEI, tra cứu thông tin bảo hành tốn thời gian khi khách mất hóa đơn giấy, cộng doanh thu và lợi nhuận cuối kỳ dễ nhầm lẫn.
- Xác định nhóm yêu cầu chức năng (bán hàng tại quầy POS, quản lý kho và số IMEI, tra cứu bảo hành, báo cáo doanh thu và lợi nhuận) cùng yêu cầu phi chức năng (dễ thao tác, chống trùng IMEI và không cho xóa máy đã bán, tốc độ phản hồi nhanh).

## 2. Phân tích chức năng hệ thống (Bài 2)
- Xây dựng sơ đồ phân rã chức năng (BFD) chia thành 4 nhánh chính: Quản lý Bán hàng, Quản lý Kho IMEI, Quản lý Bảo hành và Báo cáo Thống kê.
- Mô tả chi tiết dữ liệu đầu vào (Input), cách xử lý và kết quả đầu ra (Output) cho từng chức năng trọng tâm (`CN-01` đến `CN-04`).

## 3. Phân tích và mô hình hóa hệ thống (Bài 4)
- Xác định các tác nhân (Nhân viên bán hàng, Nhân viên kho, Quản lý cửa hàng) và phạm vi quyền hạn tương ứng.
- Xây dựng danh sách và sơ đồ Use Case tổng quát (`UC-01` đến `UC-12`), làm rõ các mối quan hệ `include`, `extend` và kế thừa.
- Viết đặc tả chi tiết các Use Case quan trọng (`UC-02`, `UC-04`, `UC-06`, `UC-09`, `UC-11`) gồm mục đích, điều kiện trước, luồng chính, luồng thay thế, ngoại lệ, output và điều kiện sau.
- Vẽ sơ đồ hoạt động (Activity Diagram) cho các luồng nghiệp vụ: tra cứu bảo hành theo IMEI, nhập kho sản phẩm kèm số IMEI (có rẽ nhánh kiểm tra hợp lệ và trùng IMEI), bán hàng và thanh toán theo IMEI.

## 4. Thiết kế giao diện web và triển khai GitHub (Bài 6)
- Thiết kế và xây dựng giao diện ứng dụng web `index.html` gồm 4 tab chính:
  - **Bán hàng (POS):** Tìm kiếm và lọc sản phẩm theo hãng, chọn đúng số IMEI giao cho khách, thêm giỏ hàng, nhập thông tin khách, chọn phương thức thanh toán và xuất hóa đơn.
  - **Kho hàng và IMEI:** Nhập thêm máy mới kèm số IMEI (có kiểm tra trùng IMEI) và theo dõi danh sách trạng thái thiết bị (`Sẵn sàng bán`, `Đã bán`, `Đang bảo hành`).
  - **Bảo hành:** Nhập số IMEI để tra cứu lịch sử bán ra, ngày mua và thời hạn bảo hành.
  - **Báo cáo:** Tự động cộng dồn và hiển thị Tổng doanh thu, Tổng giá vốn, Lợi nhuận cùng bảng lịch sử đơn hàng.
- Tạo kho mã nguồn trên GitHub, đẩy mã nguồn và kích hoạt GitHub Pages để chạy thử trực tiếp.

## Đường dẫn sản phẩm của nhóm
- **GitHub Pages (chạy thử web):** https://miechann-netizen.github.io/quan-ly-cua-hang-dien-thoai-nhom6/
- **GitHub Repository (kho mã nguồn):** https://github.com/miechann-netizen/quan-ly-cua-hang-dien-thoai-nhom6
