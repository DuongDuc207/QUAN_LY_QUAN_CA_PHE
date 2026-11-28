# Quản lý quán cà phê — Sprint 3

Nhánh lưu trữ Sprint 3 bổ sung nguyên liệu, công thức pha chế, sổ kho, nhà cung cấp và phiếu nhập lên bản bán hàng Sprint 2. Sáu module `auth`, `menu`, `orders`, `payments`, `inventory`, `suppliers` đăng ký 63 API. Có 18 bảng nghiệp vụ, gồm 11 bảng trước và bảy bảng kho/nhập hàng.

Xác nhận nhận hàng mới cộng tồn, hủy phiếu đã nhận cần đủ tồn để hoàn tác. Sổ kho lưu mọi biến động và chặn tồn âm. Ghi nhận tiêu hao theo đơn/công thức là thao tác riêng trong màn hình kho. Phiên bản cuối nằm ở [nhánh main](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/tree/main).

## Chạy tại thư mục gốc nhánh này

Cài Python, SQL Server, ODBC Driver 17 và `sqlcmd`. Sao chép `.env.example` thành `.env`, đặt `DB_SERVER` theo instance thực tế, ví dụ `localhost\SQLEXPRESS`, và đặt `DB_NAME=QLCP_DemoSprint3`. Tạo khóa riêng bằng `py -c "import secrets; print(secrets.token_hex(32))"` rồi điền vào `FLASK_SECRET_KEY`.

Script schema có lệnh xóa bảng. Chỉ nạp vào database riêng vừa tạo. Nếu tạo database báo lỗi, dừng để kiểm tra và chọn tên còn trống.

```powershell
$dbServer = 'localhost\SQLEXPRESS'
$dbName = 'QLCP_DemoSprint3'
sqlcmd -S $dbServer -E -C -b -f 65001 -d master -Q "CREATE DATABASE [$dbName]"
if ($LASTEXITCODE -ne 0) { throw 'Không tạo được database mới' }
foreach ($file in @('schema.sql', 'schema_sprint2.sql', 'schema_sprint3.sql', 'seed.sql')) {
    sqlcmd -S $dbServer -E -C -b -f 65001 -d $dbName -i (Join-Path database $file)
    if ($LASTEXITCODE -ne 0) { throw "Không nạp được $file" }
}
py tao_tai_khoan.py
py app.py
```

Tạo tài khoản quản trị viên đầu tiên rồi mở <http://localhost:5003>. `py app.py` chuẩn bị môi trường `.venv` của nhánh khi cần. Khi dùng SQL Authentication, cấu hình `DB_TRUSTED=no`, `DB_USER`, `DB_PASSWORD` trong `.env` theo quyền database đã cấp.

## Dữ liệu mẫu tùy chọn

Sau khi cài schema và seed, chạy `py tao_du_lieu_mau.py --xem-truoc` để xem nội dung rồi `py tao_du_lieu_mau.py` để nạp vào database đang cấu hình. Công cụ tạo dữ liệu có tiền tố `Mẫu - `, chạy lại giữ chỉnh sửa hiện có và dùng giao dịch để hoàn tác khi nạp lỗi. Hãy dùng database demo riêng khi cần xem dữ liệu mẫu.

## Kiểm thử trên database tạm

Chạy từ thư mục gốc nhánh. Cấu hình kết nối tới SQL Server bằng tài khoản có quyền tạo database thử, dùng `.env` đã tạo ở trên.

```powershell
.venv\Scripts\python.exe -m pip install -r requirements-dev.txt
.venv\Scripts\python.exe tests/run_isolated.py
```

Runner tạo database `QLCP_test_` với hậu tố ngẫu nhiên, nạp schema/seed, chạy pytest và dọn database trong khối `finally`. Fixture tích hợp yêu cầu tên database bắt đầu bằng `QLCP_test_`. Bộ kiểm thử bao phủ chức năng Sprint 1–3, kho, nhận/hủy phiếu nhập, dữ liệu mẫu, xử lý đồng thời và giao diện.
