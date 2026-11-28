# Quản lý quán cà phê — Sprint 2

Nhánh lưu trữ Sprint 2 chứa tài khoản, phân quyền, danh mục, thực đơn, đơn hàng, thanh toán, hóa đơn và hoàn tiền. Bốn module `auth`, `menu`, `orders`, `payments` đăng ký 38 API. Có 11 bảng nghiệp vụ, gồm sáu bảng nền và năm bảng bán hàng.

Giá được chốt vào dòng đơn, tổng tiền do backend tính. Xác nhận thanh toán thành công mới lập hóa đơn. Hủy đơn đã thu tiền cần xử lý hoàn theo quyền. Chuyển khoản/thẻ được ghi nhận và xác nhận nội bộ. Phiên bản cuối nằm ở [nhánh main](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/tree/main).

## Chạy tại thư mục gốc nhánh này

Cài Python, SQL Server, ODBC Driver 17 và `sqlcmd`. Sao chép `.env.example` thành `.env`, đặt `DB_SERVER` theo instance thực tế, ví dụ `localhost\SQLEXPRESS`, và đặt `DB_NAME=QLCP_DemoSprint2`. Tạo khóa riêng bằng `py -c "import secrets; print(secrets.token_hex(32))"` rồi điền vào `FLASK_SECRET_KEY`.

Script schema có lệnh xóa bảng. Chỉ nạp vào database riêng vừa tạo. Nếu tạo database báo lỗi, dừng để kiểm tra và chọn tên còn trống.

```powershell
$dbServer = 'localhost\SQLEXPRESS'
$dbName = 'QLCP_DemoSprint2'
sqlcmd -S $dbServer -E -C -b -f 65001 -d master -Q "CREATE DATABASE [$dbName]"
if ($LASTEXITCODE -ne 0) { throw 'Không tạo được database mới' }
foreach ($file in @('schema.sql', 'schema_sprint2.sql', 'seed.sql')) {
    sqlcmd -S $dbServer -E -C -b -f 65001 -d $dbName -i (Join-Path database $file)
    if ($LASTEXITCODE -ne 0) { throw "Không nạp được $file" }
}
py tao_tai_khoan.py
py app.py
```

Tạo tài khoản quản trị viên đầu tiên rồi mở <http://localhost:5002>. `py app.py` chuẩn bị môi trường `.venv` của nhánh khi cần. Khi dùng SQL Authentication, cấu hình `DB_TRUSTED=no`, `DB_USER`, `DB_PASSWORD` trong `.env` theo quyền database đã cấp.

## Kiểm thử trên database riêng

Tạo một database thử mới, ví dụ `QLCP_test_DemoSprint2`, và nạp ba file SQL như phần cài đặt. Trong terminal kiểm thử, đặt `DB_NAME` đúng database thử rồi chạy từ thư mục gốc nhánh.

```powershell
$env:DB_SERVER = 'localhost\SQLEXPRESS'
$env:DB_NAME = 'QLCP_test_DemoSprint2'
$env:DB_TRUSTED = 'yes'
.venv\Scripts\python.exe -m pip install -r requirements-dev.txt
.venv\Scripts\python.exe -m pytest tests -q
```

Bộ kiểm thử tự tạo và dọn các bản ghi mang tên test. Database thử do người chạy quản lý. Các kiểm thử bao phủ tài khoản, thực đơn, đơn hàng, thanh toán, hủy/hoàn, hóa đơn và giao diện.
