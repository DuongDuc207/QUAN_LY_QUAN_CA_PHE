# Quản lý quán cà phê — Sprint 1

Nhánh lưu trữ Sprint 1 chứa đăng nhập, tài khoản, phân quyền, danh mục và thực đơn. Hai module `auth` và `menu` đăng ký 21 API. Cơ sở dữ liệu có sáu bảng `VaiTro`, `Quyen`, `VaiTroQuyen`, `TaiKhoan`, `DanhMuc` và `Mon`.

Ba tệp từ `frontend/database/` đã được chuyển về `database/` và đối chiếu với [commit gốc của Sprint 1](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/tree/305542addf785b0be712a84c67eee4644ba98dac/database). Phiên bản cuối nằm ở [nhánh main](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/tree/main).

## Chạy tại thư mục gốc nhánh này

Cài Python, SQL Server, ODBC Driver 17 và `sqlcmd`. Sao chép `.env.example` thành `.env`, đặt `DB_SERVER` theo instance đang chạy, ví dụ `localhost\SQLEXPRESS`, và đặt `DB_NAME=QLCP_DemoSprint1`. Tạo khóa riêng bằng `py -c "import secrets; print(secrets.token_hex(32))"` rồi điền vào `FLASK_SECRET_KEY`.

Script schema chứa lệnh xóa bảng. Chỉ nạp vào cơ sở dữ liệu riêng vừa tạo theo lệnh dưới đây. Nếu `CREATE DATABASE` báo lỗi, dừng để kiểm tra và chọn tên còn trống.

```powershell
$dbServer = 'localhost\SQLEXPRESS'
$dbName = 'QLCP_DemoSprint1'
sqlcmd -S $dbServer -E -C -b -f 65001 -d master -Q "CREATE DATABASE [$dbName]"
if ($LASTEXITCODE -ne 0) { throw 'Không tạo được database mới' }
foreach ($file in @('schema.sql', 'seed.sql')) {
    sqlcmd -S $dbServer -E -C -b -f 65001 -d $dbName -i (Join-Path database $file)
    if ($LASTEXITCODE -ne 0) { throw "Không nạp được $file" }
}
py tao_tai_khoan.py
py app.py
```

Tạo tài khoản quản trị viên đầu tiên rồi mở <http://localhost:5001>. Dùng một database thử riêng để chạy pytest.
