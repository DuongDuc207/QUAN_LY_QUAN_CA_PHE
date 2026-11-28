# Kế hoạch và phân công 4 Sprint

Kế hoạch phân công bổ sung từ source hiện có, không phải lịch sử thực hiện đã được xác nhận. Năm 2026 được giả định vì yêu cầu chỉ cung cấp 25/09–19/11. Thời lượng tính theo ngày lịch, gồm ngày đầu và cuối. Đóng issue/milestone để hoàn thiện hồ sơ theo yêu cầu, không xác nhận nghiệm thu thực tế.

Kết quả dưới đây mô tả chức năng quan sát trong source. Tiêu chí nghiệm thu là checklist đề xuất cần kiểm chứng khi vận hành. Các ô kiểm trên issue giữ nguyên cho đến khi có bằng chứng nghiệm thu.

## Thành viên

| Họ tên | GitHub | Vai trò |
|---|---|---|
| Dương Văn Đức | @DuongDuc207 | Trưởng nhóm |
| Nguyễn Thành Đạt | @nguyenthanhdat73-07 | Database |
| Phạm Văn Hiệp | @hoanghiep-2007 | Database |
| Nguyễn Minh Đức | @minhduc240405-ai | Frontend |
| Nguyễn Đức Thành Đạt | @datnguyenvp2007-design | Backend/API |

## Căn cứ lập kế hoạch

Đối chiếu mã nguồn Sprint 1–4, các module đăng ký trong `api/index.py`, service, template, SQL và bộ kiểm thử. Ba tệp cơ sở dữ liệu Sprint 1 nằm nhầm trong `frontend/database/` và trùng với các tệp tại commit `305542a`. Nhánh `sprint1` đã đặt chúng lại trong `database/` để chạy độc lập. Đường dẫn trong bảng trỏ đến cấu trúc trước tái tổ chức hoặc thư mục gốc của bản Final.

Chưa có số liệu khảo sát hay biên bản nghiệm thu của khách hàng. `AI_COLLABORATION.md` ghi nhận hoạt động AI ngày 09/11/2026. Cách dùng AI theo từng thành viên trong nội dung thuyết trình là đề xuất.

## Sprint 1 - Project Foundation

Thời gian 2026-09-25 đến 2026-10-08, 14 ngày lịch.

Mục tiêu và vấn đề cần giải quyết — Nền tảng đăng nhập, phân quyền, tài khoản và thực đơn. Kiểm tra dữ liệu hợp lệ, phân quyền và liên kết giao diện/API.

Kết quả quan sát trong source — Snapshot có module auth/menu, 21 API, các trang login/dashboard/accounts/menu/roles.

Sản phẩm bàn giao dự kiến — Source nền tảng, đặc tả sáu bảng và hướng dẫn đăng nhập/quản trị.

| Mã | Thành viên | Nhiệm vụ | Bắt đầu | Kết thúc | Ngày lịch |
|---|---|---|---|---|---|
| [S1-01](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/1) | Dương Văn Đức | Chốt phạm vi nền tảng và Product Backlog | 2026-09-25 | 2026-09-26 | 2 |
| [S1-02](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/2) | Nguyễn Thành Đạt | Thiết kế dữ liệu tài khoản và phân quyền | 2026-09-26 | 2026-09-29 | 4 |
| [S1-03](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/3) | Phạm Văn Hiệp | Thiết kế dữ liệu nhóm món và món | 2026-09-26 | 2026-09-29 | 4 |
| [S1-04](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/4) | Nguyễn Minh Đức | Hoàn thiện đăng nhập và khung điều hướng | 2026-09-27 | 2026-10-01 | 5 |
| [S1-05](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/5) | Nguyễn Đức Thành Đạt | Hoàn thiện API xác thực và tài khoản | 2026-09-29 | 2026-10-03 | 5 |
| [S1-06](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/6) | Nguyễn Thành Đạt | Rà soát kết nối và khởi tạo dữ liệu nền tảng | 2026-09-30 | 2026-10-03 | 4 |
| [S1-07](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/7) | Phạm Văn Hiệp | Kiểm tra ràng buộc và truy vấn thực đơn | 2026-09-30 | 2026-10-03 | 4 |
| [S1-08](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/8) | Nguyễn Minh Đức | Hoàn thiện giao diện nhân sự, thực đơn và vai trò | 2026-10-02 | 2026-10-06 | 5 |
| [S1-09](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/9) | Nguyễn Đức Thành Đạt | Hoàn thiện API nhóm món và thực đơn | 2026-10-03 | 2026-10-06 | 4 |
| [S1-10](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/10) | Dương Văn Đức | Tổng hợp đánh giá và bàn giao nền tảng | 2026-10-07 | 2026-10-08 | 2 |

### Nội dung và tiêu chí từng nhiệm vụ

### S1-01 — Chốt phạm vi nền tảng và Product Backlog

Tổng hợp user story đăng nhập, tài khoản, phân quyền và thực đơn.

Kết quả cần đạt và tiêu chí nghiệm thu — Có actor, yêu cầu ưu tiên và tiêu chí nền tảng.

Nguồn đối chiếu — `sprint1/api/auth; sprint1/api/menu`.

### S1-02 — Thiết kế dữ liệu tài khoản và phân quyền

Đối chiếu VaiTro, Quyen, VaiTroQuyen, TaiKhoan.

Kết quả cần đạt và tiêu chí nghiệm thu — Mô tả khóa và liên kết quyền-vai trò-tài khoản.

Nguồn đối chiếu — `database/schema.sql; api/auth/service.py`.

### S1-03 — Thiết kế dữ liệu nhóm món và món

Đối chiếu DanhMuc, Mon và giá bán.

Kết quả cần đạt và tiêu chí nghiệm thu — Món có nhóm hợp lệ, giá và trạng thái phù hợp schema.

Nguồn đối chiếu — `database/schema.sql; api/menu/service.py`.

### S1-04 — Hoàn thiện đăng nhập và khung điều hướng

Đối chiếu login, dashboard, layout và menu theo quyền.

Kết quả cần đạt và tiêu chí nghiệm thu — Đăng nhập có phản hồi lỗi, điều hướng theo quyền.

Nguồn đối chiếu — `sprint1/frontend/templates`.

### S1-05 — Hoàn thiện API xác thực và tài khoản

Đối chiếu phiên đăng nhập, quản trị tài khoản và phân quyền.

Kết quả cần đạt và tiêu chí nghiệm thu — Đăng nhập/đăng xuất và thao tác quản trị được kiểm tra quyền.

Nguồn đối chiếu — `sprint1/api/auth; sprint1/tests/test_sprint1.py`.

### S1-06 — Rà soát kết nối và khởi tạo dữ liệu nền tảng

Đối chiếu cấu hình SQL Server và seed quyền.

Kết quả cần đạt và tiêu chí nghiệm thu — Có thứ tự khởi tạo, cấu hình mẫu và ghi nhận phần database thiếu ở snapshot Sprint 1.

Nguồn đối chiếu — `sprint1/config; sprint2/database; database/seed.sql`.

### S1-07 — Kiểm tra ràng buộc và truy vấn thực đơn

Rà soát thêm/sửa nhóm, giá món và trạng thái bán.

Kết quả cần đạt và tiêu chí nghiệm thu — Truy vấn khớp schema, trường hợp đầu vào sai được liệt kê.

Nguồn đối chiếu — `database/schema.sql; sprint1/api/menu/service.py`.

### S1-08 — Hoàn thiện giao diện nhân sự, thực đơn và vai trò

Đối chiếu bộ lọc, biểu mẫu và thao tác theo quyền.

Kết quả cần đạt và tiêu chí nghiệm thu — Các trang accounts/menu/roles gọi đúng API và có phản hồi tiếng Việt.

Nguồn đối chiếu — `sprint1/frontend/templates; sprint1/frontend/static`.

### S1-09 — Hoàn thiện API nhóm món và thực đơn

Đối chiếu tìm/lọc, thêm/sửa và ngừng bán món.

Kết quả cần đạt và tiêu chí nghiệm thu — Có tiêu chí cho dữ liệu không hợp lệ và thao tác thiếu quyền.

Nguồn đối chiếu — `sprint1/api/menu; sprint1/tests/test_sprint1.py`.

### S1-10 — Tổng hợp đánh giá và bàn giao nền tảng

Tổng hợp 21 API nền tảng và tài liệu bàn giao.

Kết quả cần đạt và tiêu chí nghiệm thu — Có danh mục sản phẩm, tiêu chí đối chiếu và ghi nhận snapshot thiếu database.

Nguồn đối chiếu — `sprint1/api/index.py; sprint1/README.md`.

### Tồn đọng sau Sprint 1

Khi bàn giao lại, các tệp cơ sở dữ liệu Sprint 1 đã được chuyển về đúng vị trí để chạy độc lập. Đơn hàng, kho và báo cáo được chuyển sang các Sprint sau.

## Sprint 2 - Core Development

Thời gian 2026-10-09 đến 2026-10-22, 14 ngày lịch.

Mục tiêu và vấn đề cần giải quyết — Đơn hàng, thanh toán, hóa đơn và hoàn tiền. Kiểm tra dữ liệu hợp lệ, phân quyền và liên kết giao diện/API.

Kết quả quan sát trong source — Thêm orders/payments, 17 API mới, tổng 38 API và POS/đơn/hóa đơn.

Sản phẩm bàn giao dự kiến — Source Sprint 2, schema thêm năm bảng và kịch bản bán hàng-thu tiền-hóa đơn.

| Mã | Thành viên | Nhiệm vụ | Bắt đầu | Kết thúc | Ngày lịch |
|---|---|---|---|---|---|
| [S2-01](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/11) | Dương Văn Đức | Phân tích quy trình bán hàng Sprint 2 | 2026-10-09 | 2026-10-10 | 2 |
| [S2-02](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/12) | Nguyễn Thành Đạt | Thiết kế đơn hàng và chi tiết đơn | 2026-10-10 | 2026-10-13 | 4 |
| [S2-03](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/13) | Phạm Văn Hiệp | Thiết kế thanh toán, hóa đơn và hoàn tiền | 2026-10-10 | 2026-10-13 | 4 |
| [S2-04](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/14) | Nguyễn Minh Đức | Hoàn thiện màn hình bán hàng tại quầy | 2026-10-11 | 2026-10-16 | 6 |
| [S2-05](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/15) | Nguyễn Đức Thành Đạt | Hoàn thiện API đơn hàng và trạng thái | 2026-10-13 | 2026-10-17 | 5 |
| [S2-06](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/16) | Nguyễn Thành Đạt | Rà soát nâng cấp schema và quyền bán hàng | 2026-10-14 | 2026-10-17 | 4 |
| [S2-07](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/17) | Phạm Văn Hiệp | Kiểm tra giao dịch chống thanh toán trùng | 2026-10-14 | 2026-10-18 | 5 |
| [S2-08](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/18) | Nguyễn Minh Đức | Hoàn thiện danh sách đơn và in hóa đơn | 2026-10-17 | 2026-10-20 | 4 |
| [S2-09](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/19) | Nguyễn Đức Thành Đạt | Hoàn thiện API thanh toán, hóa đơn và hoàn tiền | 2026-10-17 | 2026-10-20 | 4 |
| [S2-10](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/20) | Dương Văn Đức | Tổng hợp kiểm tra và bàn giao bán hàng | 2026-10-21 | 2026-10-22 | 2 |

### Nội dung và tiêu chí từng nhiệm vụ

### S2-01 — Phân tích quy trình bán hàng Sprint 2

Chốt tạo đơn, thanh toán, hóa đơn và hoàn tiền theo source.

Kết quả cần đạt và tiêu chí nghiệm thu — Phân biệt trạng thái đơn và thanh toán, có tiêu chí hủy/hoàn.

Nguồn đối chiếu — `sprint2/api/orders; sprint2/api/payments`.

### S2-02 — Thiết kế đơn hàng và chi tiết đơn

Đối chiếu DonHang, ChiTietDonHang và giá chốt khi thêm món.

Kết quả cần đạt và tiêu chí nghiệm thu — Mô tả khóa ngoại, tổng tiền và bảo toàn giá lịch sử.

Nguồn đối chiếu — `sprint2/database/schema_sprint2.sql`.

### S2-03 — Thiết kế thanh toán, hóa đơn và hoàn tiền

Đối chiếu ThanhToan, HoaDon, HoanTien và chỉ mục hiệu lực.

Kết quả cần đạt và tiêu chí nghiệm thu — Mỗi đơn tối đa một thanh toán hiệu lực và có ràng buộc mã giao dịch.

Nguồn đối chiếu — `sprint2/database/schema_sprint2.sql`.

### S2-04 — Hoàn thiện màn hình bán hàng tại quầy

Đối chiếu chọn món, số lượng, ghi chú và hộp thu tiền.

Kết quả cần đạt và tiêu chí nghiệm thu — Người có quyền có thể tạo đơn, chọn phương thức và ghi nhận thanh toán.

Nguồn đối chiếu — `sprint2/frontend/templates; sprint2/frontend/static`.

### S2-05 — Hoàn thiện API đơn hàng và trạng thái

Đối chiếu tính tiền backend, chốt giá và quy tắc sửa/hủy.

Kết quả cần đạt và tiêu chí nghiệm thu — API tính tổng từ CSDL, chặn sửa đơn đã thu tiền và trạng thái không hợp lệ.

Nguồn đối chiếu — `sprint2/api/orders; sprint2/tests/test_sprint2.py`.

### S2-06 — Rà soát nâng cấp schema và quyền bán hàng

Đối chiếu schema Sprint 2 và seed quyền order/payment.

Kết quả cần đạt và tiêu chí nghiệm thu — Có trình tự nâng cấp, danh sách quyền và liên kết dữ liệu cũ.

Nguồn đối chiếu — `sprint2/database/schema_sprint2.sql; sprint2/database/seed.sql`.

### S2-07 — Kiểm tra giao dịch chống thanh toán trùng

Rà soát khóa dòng đơn, chỉ mục hiệu lực và hoàn tác.

Kết quả cần đạt và tiêu chí nghiệm thu — Có checklist thanh toán trùng, giao dịch lỗi và liên kết hóa đơn/hoàn tiền.

Nguồn đối chiếu — `sprint2/api/payments/service.py; sprint2/database/schema_sprint2.sql`.

### S2-08 — Hoàn thiện danh sách đơn và in hóa đơn

Đối chiếu lọc đơn, trạng thái, hủy/hoàn và mẫu in.

Kết quả cần đạt và tiêu chí nghiệm thu — Nút theo quyền, số tiền và trạng thái khớp phản hồi API.

Nguồn đối chiếu — `sprint2/frontend/templates/orders; sprint2/frontend/templates/invoices`.

### S2-09 — Hoàn thiện API thanh toán, hóa đơn và hoàn tiền

Đối chiếu tiền mặt/chuyển khoản/thẻ, xác nhận và hoàn tiền.

Kết quả cần đạt và tiêu chí nghiệm thu — Chỉ lập hóa đơn sau xác nhận thành công, hoàn tiền cần đúng quyền.

Nguồn đối chiếu — `sprint2/api/payments; sprint2/tests/test_sprint2.py`.

### S2-10 — Tổng hợp kiểm tra và bàn giao bán hàng

Lập checklist thực đơn → đơn → thanh toán → hóa đơn, tổng hợp 38 API.

Kết quả cần đạt và tiêu chí nghiệm thu — Có snapshot, tiêu chí kiểm tra và tồn đọng kho/khuyến mãi/báo cáo/nhân sự.

Nguồn đối chiếu — `sprint2/api/index.py; sprint2/tests`.

### Tồn đọng sau Sprint 2

Kho, khuyến mãi, báo cáo và nhân sự chưa thuộc phạm vi Sprint 2. Thanh toán chuyển khoản/thẻ chỉ ghi nhận nội bộ.

## Sprint 3 - Integration & Enhancement

Thời gian 2026-10-23 đến 2026-11-05, 14 ngày lịch.

Mục tiêu và vấn đề cần giải quyết — Kho nguyên liệu, công thức, nhà cung cấp và nhập hàng. Kiểm tra dữ liệu hợp lệ, phân quyền và liên kết giao diện/API.

Kết quả quan sát trong source — Thêm inventory/suppliers, 25 API mới, tổng 63 API và kho/công thức/nhập hàng.

Sản phẩm bàn giao dự kiến — Source Sprint 3, schema thêm bảy bảng và kịch bản nhập/tiêu hao kho.

| Mã | Thành viên | Nhiệm vụ | Bắt đầu | Kết thúc | Ngày lịch |
|---|---|---|---|---|---|
| [S3-01](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/21) | Dương Văn Đức | Lập kế hoạch tích hợp kho và nhập hàng | 2026-10-23 | 2026-10-24 | 2 |
| [S3-02](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/22) | Nguyễn Thành Đạt | Thiết kế nguyên liệu, công thức và lịch sử kho | 2026-10-24 | 2026-10-27 | 4 |
| [S3-03](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/23) | Phạm Văn Hiệp | Thiết kế nhà cung cấp và chứng từ nhập | 2026-10-24 | 2026-10-27 | 4 |
| [S3-04](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/24) | Nguyễn Minh Đức | Hoàn thiện màn hình kho và công thức | 2026-10-25 | 2026-10-30 | 6 |
| [S3-05](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/25) | Nguyễn Đức Thành Đạt | Hoàn thiện API kho, công thức và sổ cái | 2026-10-27 | 2026-10-31 | 5 |
| [S3-06](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/26) | Nguyễn Thành Đạt | Kiểm tra nhất quán số dư và lịch sử kho | 2026-10-28 | 2026-11-01 | 5 |
| [S3-07](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/27) | Phạm Văn Hiệp | Kiểm tra giao dịch nhận và hủy phiếu nhập | 2026-10-28 | 2026-11-01 | 5 |
| [S3-08](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/28) | Nguyễn Minh Đức | Hoàn thiện giao diện nhà cung cấp và phiếu nhập | 2026-10-31 | 2026-11-03 | 4 |
| [S3-09](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/29) | Nguyễn Đức Thành Đạt | Hoàn thiện API nhà cung cấp và nhập hàng | 2026-10-31 | 2026-11-03 | 4 |
| [S3-10](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/30) | Dương Văn Đức | Tổng hợp tích hợp và bàn giao Sprint 3 | 2026-11-04 | 2026-11-05 | 2 |

### Nội dung và tiêu chí từng nhiệm vụ

### S3-01 — Lập kế hoạch tích hợp kho và nhập hàng

Chốt nguyên liệu, công thức, nhà cung cấp, phiếu nhập và kiểm kê.

Kết quả cần đạt và tiêu chí nghiệm thu — Phân biệt nhập/xuất kho và thao tác tiêu hao theo đơn từ kho.

Nguồn đối chiếu — `sprint3/api/inventory; sprint3/api/suppliers`.

### S3-02 — Thiết kế nguyên liệu, công thức và lịch sử kho

Đối chiếu NguyenLieu, CongThuc, CongThucLichSu, LichSuKho.

Kết quả cần đạt và tiêu chí nghiệm thu — Mô tả định lượng, lịch sử biến động và liên kết đơn-nguyên liệu.

Nguồn đối chiếu — `sprint3/database/schema_sprint3.sql`.

### S3-03 — Thiết kế nhà cung cấp và chứng từ nhập

Đối chiếu NhaCungCap, PhieuNhap, ChiTietPhieuNhap.

Kết quả cần đạt và tiêu chí nghiệm thu — Phiếu liên kết nhà cung cấp, chi tiết và ràng buộc số lượng/đơn giá.

Nguồn đối chiếu — `sprint3/database/schema_sprint3.sql`.

### S3-04 — Hoàn thiện màn hình kho và công thức

Đối chiếu nguyên liệu, sắp hết, lịch sử, kiểm kê và tiêu hao theo đơn.

Kết quả cần đạt và tiêu chí nghiệm thu — Biểu mẫu theo quyền, xem định lượng và lịch sử công thức.

Nguồn đối chiếu — `sprint3/frontend/templates; sprint3/frontend/static/js/kho.js`.

### S3-05 — Hoàn thiện API kho, công thức và sổ cái

Đối chiếu ledger, khóa nguyên liệu, chặn âm và chống tiêu hao lặp.

Kết quả cần đạt và tiêu chí nghiệm thu — Biến động có lịch sử, tiêu hao theo đơn bằng thao tác kho tường minh.

Nguồn đối chiếu — `sprint3/api/inventory/service.py; sprint3/api/inventory/ledger.py`.

### S3-06 — Kiểm tra nhất quán số dư và lịch sử kho

Rà soát ràng buộc sổ cái và chỉ mục tiêu hao theo đơn-nguyên liệu.

Kết quả cần đạt và tiêu chí nghiệm thu — Có checklist số dư trước/sau, hoàn tác thiếu kho và chống tiêu hao lặp.

Nguồn đối chiếu — `sprint3/database/schema_sprint3.sql; sprint3/tests/test_sprint3_kho.py`.

### S3-07 — Kiểm tra giao dịch nhận và hủy phiếu nhập

Đối chiếu nhận phiếu mới cộng kho, hủy phiếu đã nhận phải trừ lại.

Kết quả cần đạt và tiêu chí nghiệm thu — Nhận không cộng kho lặp, hủy bị chặn khi tồn không đủ để trừ.

Nguồn đối chiếu — `sprint3/api/suppliers/service.py; sprint3/tests/test_sprint3_nhap_hang.py`.

### S3-08 — Hoàn thiện giao diện nhà cung cấp và phiếu nhập

Đối chiếu tìm/lọc, lập/sửa phiếu, xác nhận và hủy.

Kết quả cần đạt và tiêu chí nghiệm thu — Tổng tiền/trạng thái khớp API, nút nhận/hủy theo quyền.

Nguồn đối chiếu — `sprint3/frontend/templates/suppliers; sprint3/frontend/static`.

### S3-09 — Hoàn thiện API nhà cung cấp và nhập hàng

Đối chiếu tính tiền server và chuyển trạng thái cùng ghi sổ cái.

Kết quả cần đạt và tiêu chí nghiệm thu — Có tiêu chí thêm/sửa, nhận/hủy phiếu và hoàn tác giao dịch lỗi.

Nguồn đối chiếu — `sprint3/api/suppliers; sprint3/tests/test_sprint3_nhap_hang.py`.

### S3-10 — Tổng hợp tích hợp và bàn giao Sprint 3

Tổng hợp 63 API và kịch bản công thức → nhập/tiêu hao kho.

Kết quả cần đạt và tiêu chí nghiệm thu — Có danh mục sản phẩm, checklist tích hợp và tồn đọng chuyển Sprint 4.

Nguồn đối chiếu — `sprint3/api/index.py; sprint3/tests`.

### Tồn đọng sau Sprint 3

Tiêu hao theo đơn thực hiện bằng thao tác tường minh từ kho, chưa có hook tự trừ khi thu tiền. Module khuyến mãi/báo cáo/nhân sự chưa được đăng ký trong Sprint 3.

## Sprint 4 - Final Delivery

Thời gian 2026-11-06 đến 2026-11-19, 14 ngày lịch.

Mục tiêu và vấn đề cần giải quyết — Khuyến mãi, báo cáo, nhân viên, lịch làm và bàn giao Final. Kiểm tra dữ liệu hợp lệ, phân quyền và liên kết giao diện/API.

Kết quả quan sát trong source — Thêm promotions/reports/employees, 27 API mới, tổng 90 API và thu tiền trước pha chế.

Sản phẩm bàn giao dự kiến — Main Final, schema lũy kế, hướng dẫn cài đặt, hồ sơ GitHub và TXT 12 slide.

| Mã | Thành viên | Nhiệm vụ | Bắt đầu | Kết thúc | Ngày lịch |
|---|---|---|---|---|---|
| [S4-01](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/31) | Dương Văn Đức | Chốt phạm vi cuối và kịch bản bàn giao | 2026-11-06 | 2026-11-07 | 2 |
| [S4-02](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/32) | Nguyễn Thành Đạt | Hoàn thiện dữ liệu khuyến mãi và thanh toán | 2026-11-07 | 2026-11-10 | 4 |
| [S4-03](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/33) | Phạm Văn Hiệp | Hoàn thiện dữ liệu nhân viên, ca và lịch | 2026-11-07 | 2026-11-10 | 4 |
| [S4-04](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/34) | Nguyễn Minh Đức | Hoàn thiện giao diện khuyến mãi và báo cáo | 2026-11-08 | 2026-11-13 | 6 |
| [S4-05](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/35) | Nguyễn Đức Thành Đạt | Hoàn thiện API khuyến mãi, báo cáo và thu tiền tại quầy | 2026-11-10 | 2026-11-15 | 6 |
| [S4-06](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/36) | Nguyễn Thành Đạt | Đối soát báo cáo và cập nhật quyền | 2026-11-11 | 2026-11-15 | 5 |
| [S4-07](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/37) | Phạm Văn Hiệp | Rà soát nâng cấp CSDL và lịch nhân viên | 2026-11-11 | 2026-11-15 | 5 |
| [S4-08](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/38) | Nguyễn Minh Đức | Hoàn thiện giao diện nhân viên và lịch tuần | 2026-11-14 | 2026-11-17 | 4 |
| [S4-09](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/39) | Nguyễn Đức Thành Đạt | Hoàn thiện API nhân viên, ca và lịch làm | 2026-11-14 | 2026-11-17 | 4 |
| [S4-10](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/40) | Dương Văn Đức | Tổng hợp báo cáo, hồ sơ GitHub và bàn giao Final | 2026-11-18 | 2026-11-19 | 2 |

### Nội dung và tiêu chí từng nhiệm vụ

### S4-01 — Chốt phạm vi cuối và kịch bản bàn giao

Chốt khuyến mãi, báo cáo, nhân viên, lịch và thu tiền trước pha chế.

Kết quả cần đạt và tiêu chí nghiệm thu — Có checklist actor/quyền/nghiệp vụ đối chiếu 90 API.

Nguồn đối chiếu — `api/index.py; api/pages.py; tests/test_sprint4.py`.

### S4-02 — Hoàn thiện dữ liệu khuyến mãi và thanh toán

Đối chiếu KhuyenMai, SuDungKhuyenMai và thanh toán đơn tổng bằng 0.

Kết quả cần đạt và tiêu chí nghiệm thu — Có trình tự nâng cấp, bảng bổ sung giữ dữ liệu cũ và tiêu chí chạy lại.

Nguồn đối chiếu — `database/update_01_promotions.sql; database/update_03_counter_checkout.sql`.

### S4-03 — Hoàn thiện dữ liệu nhân viên, ca và lịch

Đối chiếu NhanVien, CaLamViec, LichLamViec và liên kết tài khoản.

Kết quả cần đạt và tiêu chí nghiệm thu — Mô tả khóa/ràng buộc, ca qua đêm và bảng còn thiếu.

Nguồn đối chiếu — `database/update_02_staff_schedule.sql`.

### S4-04 — Hoàn thiện giao diện khuyến mãi và báo cáo

Đối chiếu mã giảm giá, POS và chín nhóm báo cáo.

Kết quả cần đạt và tiêu chí nghiệm thu — Lọc ngày/trạng thái và thông báo lỗi, tiền giảm do backend trả.

Nguồn đối chiếu — `frontend/templates/promotions; frontend/templates/reports; frontend/templates`.

### S4-05 — Hoàn thiện API khuyến mãi, báo cáo và thu tiền tại quầy

Đối chiếu tính giảm, lượt dùng, doanh thu thu trừ hoàn, thanh toán trước pha chế.

Kết quả cần đạt và tiêu chí nghiệm thu — Thanh toán thành công mới đưa đơn mới sang chờ pha chế, đơn 0 đồng vẫn xác nhận và lập hóa đơn.

Nguồn đối chiếu — `api/promotions; api/reports; api/payments/service.py; api/orders/service.py`.

### S4-06 — Đối soát báo cáo và cập nhật quyền

Đối chiếu doanh thu, hoàn tiền, kho, nhập hàng, khuyến mãi và seed quyền.

Kết quả cần đạt và tiêu chí nghiệm thu — Có checklist chín báo cáo, quyền truy cập, mặc định 7 và tối đa 366 ngày.

Nguồn đối chiếu — `api/reports/service.py; database/seed.sql; database/update_04_missing_permissions.sql`.

### S4-07 — Rà soát nâng cấp CSDL và lịch nhân viên

Đối chiếu script bổ sung và điều kiện trùng ca/trùng giờ.

Kết quả cần đạt và tiêu chí nghiệm thu — Có trình tự sao lưu/nâng cấp, checklist ca qua đêm, nghỉ việc và lịch tương lai.

Nguồn đối chiếu — `database/update_02_staff_schedule.sql; api/employees/service.py`.

### S4-08 — Hoàn thiện giao diện nhân viên và lịch tuần

Đối chiếu hồ sơ, xếp/đổi ca, chấm công và lịch cá nhân.

Kết quả cần đạt và tiêu chí nghiệm thu — Thao tác đúng quyền, lịch nhất quán, báo lỗi khi xung đột.

Nguồn đối chiếu — `frontend/templates/employees; frontend/static/js`.

### S4-09 — Hoàn thiện API nhân viên, ca và lịch làm

Đối chiếu hồ sơ gắn tài khoản, ca qua đêm, trùng giờ và nghỉ việc.

Kết quả cần đạt và tiêu chí nghiệm thu — Chặn lịch xung đột, không xếp ca cho nhân viên nghỉ, giới hạn xem lịch theo quyền.

Nguồn đối chiếu — `api/employees; tests/test_sprint4.py`.

### S4-10 — Tổng hợp báo cáo, hồ sơ GitHub và bàn giao Final

Chuẩn hóa main Final, lưu snapshot, tổng hợp phân công và nội dung 12 slide.

Kết quả cần đạt và tiêu chí nghiệm thu — Có README, bảng phân công, TXT, liên kết milestone/issue và ghi rõ kết quả kiểm chứng.

Nguồn đối chiếu — `README.md; PHAN_CONG_4_SPRINT.md; NOI_DUNG_THUYET_TRINH.txt`.

### Tồn đọng sau Sprint 4

Chưa có tích hợp cổng thanh toán thực tế, tính lương hoặc đặt hàng khách trực tuyến. Nghiệm thu vận hành cần đối chiếu môi trường SQL Server và kết quả chạy kiểm thử.

## Quản lý hồ sơ

- Mỗi Sprint có 10 nhiệm vụ, mỗi thành viên hai nhiệm vụ trong từng Sprint.
- Hai thành viên Database phụ trách schema, SQL và kiểm tra dữ liệu. Frontend và Backend/API theo đúng chuyên môn. Trưởng nhóm điều phối và tổng hợp báo cáo.
- Mỗi issue liên kết một milestone tương ứng. Ngày bắt đầu, kết thúc và thời lượng đặt trong nội dung issue.
- Đóng toàn bộ issue/milestone sau khi tạo, gán và kiểm tra theo yêu cầu hồ sơ. Các tiêu chí chưa có bằng chứng nghiệm thu giữ trạng thái chưa đánh dấu.
- github-backlog.json là dữ liệu tạo và đối chiếu. Kết quả thao tác thật trên GitHub được ghi trong báo cáo bàn giao của dự án.
