# Quản lý quán cà phê — Sprint 4 Final

Nhánh `main` chứa phiên bản cuối, chạy trực tiếp từ thư mục gốc. Ứng dụng phục vụ quản trị viên, quản lý và nhân viên quán qua giao diện tiếng Việt.

## Chức năng

- Đăng nhập, quản lý tài khoản và phân quyền theo vai trò.
- Danh mục, thực đơn, giá bán và trạng thái kinh doanh của món.
- Gọi món tại quầy, sửa đơn trước khi thu tiền, thanh toán, hóa đơn và hoàn tiền theo quyền.
- Nguyên liệu, cảnh báo sắp hết, kiểm kê, xuất kho, công thức và ghi nhận tiêu hao theo đơn.
- Nhà cung cấp, phiếu nhập, xác nhận nhận hàng và cập nhật sổ kho.
- Khuyến mãi theo phần trăm hoặc số tiền, giới hạn thời gian và lượt sử dụng.
- Chín nhóm báo cáo về doanh thu, đơn hàng, món bán chạy, thanh toán, hủy và hoàn tiền, tồn kho, nhập hàng, khuyến mãi và tổng quan.
- Hồ sơ nhân viên, ca qua đêm, lịch làm việc, kiểm tra trùng giờ và chấm công.

Thu ngân xác nhận thanh toán thành công để hệ thống lập hóa đơn và đưa đơn vào hàng chờ pha chế. Đơn được giảm về 0 đồng vẫn cần xác nhận. Tiêu hao nguyên liệu theo công thức được ghi nhận bằng thao tác riêng tại màn hình kho. Thanh toán tiền mặt, chuyển khoản và thẻ được ghi nhận, xác nhận trong ứng dụng.

Công nghệ sử dụng gồm Python, Flask 3, Jinja2, HTML/CSS/JavaScript, Microsoft SQL Server và pyodbc. API sử dụng tiền tố `/api/v1`.

## Thành viên và hồ sơ dự án

| Thành viên | GitHub | Phụ trách |
| --- | --- | --- |
| Dương Văn Đức | [DuongDuc207](https://github.com/DuongDuc207) | Trưởng nhóm, yêu cầu, tiến độ và báo cáo |
| Nguyễn Thành Đạt | [nguyenthanhdat73-07](https://github.com/nguyenthanhdat73-07) | Database |
| Phạm Văn Hiệp | [hoanghiep-2007](https://github.com/hoanghiep-2007) | Database |
| Nguyễn Minh Đức | [minhduc240405-ai](https://github.com/minhduc240405-ai) | Frontend |
| Nguyễn Đức Thành Đạt | [datnguyenvp2007-design](https://github.com/datnguyenvp2007-design) | Backend/API |

- [Phân công chi tiết bốn Sprint](docs/PHAN_CONG_4_SPRINT.md)
- [Nội dung thuyết trình 12 slide](docs/NOI_DUNG_THUYET_TRINH.txt)
- [Báo cáo bàn giao và thay đổi GitHub](docs/BAO_CAO_BAN_GIAO_GITHUB.md)
- [Bốn Milestones đã đóng](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/milestones?state=closed)

Kế hoạch 25/09–19/11/2026 được xây dựng hồi cứu từ chức năng trong source code. Ngày phân công, nội dung khảo sát và cách sử dụng AI đề xuất được chú thích trong hồ sơ. Việc đóng Issues và Milestones hoàn thiện hồ sơ quản lý, không xác nhận nghiệm thu thực tế của khách hàng.

## Cài đặt trên Windows

Cài Python (3.12 theo cấu hình dự án hoặc 3.14 như môi trường kiểm thử bàn giao), SQL Server, Microsoft ODBC Driver 17 for SQL Server và công cụ `sqlcmd`. SQL Server cần đang hoạt động. Các lệnh dưới đây dùng Windows Authentication và instance `localhost\SQLEXPRESS`.

Mở PowerShell tại thư mục gốc repository.

```powershell
if (-not (Test-Path .env)) { Copy-Item .env.example .env }
py -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
py -c "import secrets; print(secrets.token_hex(32))"
```

Chép khóa vừa tạo vào `FLASK_SECRET_KEY` trong `.env`. Khóa phải riêng và có ít nhất 32 ký tự. Cấu hình các giá trị sau theo máy sử dụng.

```dotenv
DB_SERVER=localhost\SQLEXPRESS
DB_NAME=QLCP_DemoFinal
DB_DRIVER=ODBC Driver 17 for SQL Server
DB_TRUSTED=yes
DB_USER=
DB_PASSWORD=
FLASK_SECRET_KEY=<khóa vừa tạo>
PORT=5004
```

Ứng dụng đọc `.env` cạnh `app.py`. Biến môi trường của PowerShell được ưu tiên hơn `.env`. Nếu dùng SQL Authentication, đặt `DB_TRUSTED=no` và điền tài khoản SQL có quyền trên cơ sở dữ liệu tương ứng. File `.env` và môi trường `.venv` được bỏ qua bởi Git.

### Khởi tạo cơ sở dữ liệu mới

`schema.sql` chứa lệnh xóa bảng. Chỉ thực hiện khối lệnh này với cơ sở dữ liệu riêng mới tạo, chưa có dữ liệu cần giữ. Lệnh tạo database sẽ dừng nếu tên đã tồn tại. Đổi cả tên database trong lệnh và `.env` khi cần dùng tên khác.

```powershell
$dbServer = 'localhost\SQLEXPRESS'
$dbName = 'QLCP_DemoFinal'
sqlcmd -S $dbServer -E -C -b -f 65001 -d master -Q "CREATE DATABASE [$dbName]"
if ($LASTEXITCODE -ne 0) { throw 'Không tạo được database mới. Kiểm tra tên database và quyền SQL Server.' }

$sqlFiles = @(
    'database\schema.sql'
    'database\schema_sprint2.sql'
    'database\schema_sprint3.sql'
    'database\update_01_promotions.sql'
    'database\update_02_staff_schedule.sql'
    'database\update_03_counter_checkout.sql'
    'database\seed.sql'
)
foreach ($sqlFile in $sqlFiles) {
    sqlcmd -S $dbServer -E -C -b -f 65001 -d $dbName -i $sqlFile
    if ($LASTEXITCODE -ne 0) { throw "Lỗi khởi tạo tại $sqlFile" }
}
.\.venv\Scripts\python.exe tao_tai_khoan.py
.\.venv\Scripts\python.exe app.py
```

Chọn vai trò quản trị viên khi tạo tài khoản đầu tiên, sau đó mở <http://localhost:5004>. `seed.sql` nạp vai trò và quyền mặc định. Thêm món và dữ liệu kinh doanh qua giao diện. Lệnh `py app.py` cũng hỗ trợ tự chuẩn bị môi trường riêng trong lần chạy đầu.

### Cơ sở dữ liệu đã có

Sao lưu trước khi cập nhật. Chọn đúng script tăng dần theo bảng hoặc quyền còn thiếu, dùng cùng các tùy chọn `sqlcmd -C -b -f 65001` và tên database đang cấu hình.

| Script trong `database/` | Mục đích |
| --- | --- |
| `update_01_promotions.sql` | Bổ sung bảng khuyến mãi và lượt sử dụng |
| `update_02_staff_schedule.sql` | Bổ sung nhân viên, ca và lịch làm việc |
| `update_03_counter_checkout.sql` | Cho phép xác nhận thanh toán đơn 0 đồng |
| `update_04_missing_permissions.sql` | Bổ sung quyền mặc định còn thiếu, không xóa quyền đã cấp |
| `fix_database_access.sql` | Sửa ánh xạ login được chỉ định trong script khi database báo không truy cập được |

Đọc script sửa quyền truy cập và kiểm tra tên login/database trước khi chạy bằng tài khoản quản trị SQL Server. `schema.sql`, `schema_sprint2.sql` và `seed.sql` dành cho quy trình khởi tạo riêng ở trên. Chạy lại `seed.sql` sẽ gán lại quyền mặc định. Nếu đã tùy chỉnh vai trò, rà soát các quyền mặc định mà `update_04_missing_permissions.sql` sẽ bổ sung.

## Kiểm thử

Bộ pytest tích hợp ghi dữ liệu thử vào SQL Server. Tạo cơ sở dữ liệu riêng mới có tên bắt đầu `QLCP_`, ví dụ `QLCP_TestFinal`, rồi khởi tạo đầy đủ schema theo quy trình trên với `$dbName` tương ứng. Trong PowerShell chạy kiểm thử, đặt rõ database đích.

```powershell
.\.venv\Scripts\python.exe -m pip install -r requirements-dev.txt
$env:DB_NAME = 'QLCP_TestFinal'
.\.venv\Scripts\python.exe -m pytest tests\ -q
Remove-Item Env:DB_NAME
```

Các bài kiểm thử bao phủ auth/menu, đơn hàng/thanh toán, kho/nhập hàng, khuyến mãi/báo cáo/nhân sự và giao diện. Kết quả kiểm tra thực hiện khi bàn giao được ghi trong báo cáo bàn giao.

## Cấu trúc và phiên bản lưu trữ

```text
api/          Routes, phân quyền và xử lý nghiệp vụ
config/       Đọc cấu hình môi trường
database/     Kết nối SQL Server, schema và script cập nhật
frontend/     Template Jinja2, CSS, JavaScript và hình ảnh
tests/        Kiểm thử ứng dụng
docs/         Phân công, nội dung thuyết trình và báo cáo bàn giao
app.py        Điểm chạy phiên bản cuối
```

| Nhánh | Nội dung |
| --- | --- |
| [main](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/tree/main) | Sprint 4 Final tại thư mục gốc |
| [sprint1](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/tree/sprint1) | Nền tảng auth, phân quyền và thực đơn |
| [sprint2](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/tree/sprint2) | Đơn hàng, thanh toán và hóa đơn |
| [sprint3](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/tree/sprint3) | Kho, công thức, nhà cung cấp và nhập hàng |
| [archive/pre-final](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/tree/archive/pre-final) | Cấu trúc repository và tài liệu trước tái tổ chức |

Tài liệu Word cũ, README bổ sung, các bản thư mục trùng và nhật ký trước bàn giao được lưu trên nhánh archive để tra cứu cùng lịch sử commit. Khi dùng phiên bản cũ, xem README của nhánh tương ứng và cấu hình một database riêng.

## Phạm vi bàn giao

Phiên bản hiện tại phục vụ vận hành nội bộ qua trình duyệt. Các hạng mục phát triển tiếp gồm kết nối cổng thanh toán, tự động ghi nhận tiêu hao khi xử lý đơn và chuẩn bị cấu hình triển khai production. Điểm chạy `app.py` đang dùng Flask development server với chế độ debug. Chi tiết hạn chế và phần kiểm chứng còn thiếu được ghi trong báo cáo bàn giao.
