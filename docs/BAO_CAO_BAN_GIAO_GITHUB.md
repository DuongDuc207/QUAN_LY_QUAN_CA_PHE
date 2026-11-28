# Báo cáo bàn giao GitHub — Quản lý quán cà phê

Hồ sơ bàn giao ngày 28/11/2026 cho [repository QUAN_LY_QUAN_CA_PHE](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE). Bản Sprint 4 Final chạy tại thư mục gốc của `main`. Bốn Sprint trong kế hoạch là giai đoạn đề xuất từ 25/09 đến 19/11/2026, dựa trên các bản mã nguồn và mốc năm trong tài liệu dự án.

## Tổ chức lại repository

| Nhánh | Nội dung bàn giao |
| --- | --- |
| `main` | Đưa mã nguồn từ `sprint4/` của commit `6bccee6` lên thư mục gốc. Đồng bộ bản căn đều lưới thực đơn, bộ lọc nhóm món và hai script sửa database đã có trong workspace. Cập nhật lệnh chạy Windows và README. |
| `sprint1` | Lưu bản nền tảng ở thư mục gốc. Chuyển ba tệp `frontend/database/` về `database/`, đối chiếu đúng nội dung với commit `305542a`. |
| `sprint2` | Lưu bản đơn hàng và thanh toán ở thư mục gốc, kèm hướng dẫn khởi tạo riêng. |
| `sprint3` | Lưu bản kho và nhập hàng ở thư mục gốc, kèm hướng dẫn chạy kiểm thử cô lập. |
| `archive/pre-final` | Trỏ đúng commit `6bccee6ec6ac71f547e8631d49fa242c888367c6`, giữ toàn bộ thư mục và tài liệu gốc. |

Nhánh chính được cập nhật theo lịch sử hiện có. Bản trước tái tổ chức, các thư mục trùng, báo cáo Word N07, ghi chép AI và nhật ký cũ có thể tra cứu trên [nhánh lưu trữ](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/tree/archive/pre-final). Mã đang dùng trên `main` tập trung ở `api/`, `config/`, `database/`, `frontend/`, `tests/` và `docs/`.

## Nhiệm vụ trên GitHub

Mỗi thành viên có hai nhiệm vụ mỗi Sprint, tổng cộng tám nhiệm vụ/người. Mỗi Issue có người phụ trách, ngày bắt đầu, ngày kết thúc, số ngày lịch, nhãn, kết quả cần đạt và checklist nghiệm thu. Quyền giao Issue đã được kiểm tra cho cả năm tài khoản. Đã đối chiếu qua API GitHub các nhãn, Assignee, Milestone và trạng thái đóng.

| Milestone | Lịch đề xuất | Issues | Đã đóng |
| --- | --- | --- | ---: |
| [Sprint 1 - Project Foundation](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/milestone/1) | 25/09–08/10/2026 | [#1](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/1)–[#10](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/10) | 10/10 |
| [Sprint 2 - Core Development](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/milestone/2) | 09/10–22/10/2026 | [#11](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/11)–[#20](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/20) | 10/10 |
| [Sprint 3 - Integration & Enhancement](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/milestone/3) | 23/10–05/11/2026 | [#21](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/21)–[#30](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/30) | 10/10 |
| [Sprint 4 - Final Delivery](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/milestone/4) | 06/11–19/11/2026 | [#31](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/31)–[#40](https://github.com/DuongDuc207/QUAN_LY_QUAN_CA_PHE/issues/40) | 10/10 |

Các Issue và Milestone được đóng để hoàn thiện hồ sơ. Checklist nghiệm thu chưa được đánh dấu vì chưa có biên bản nghiệm thu của khách hàng. Ngày trên GitHub phản ánh ngày tạo hồ sơ, còn các khoảng thời gian đề xuất nằm trong nội dung Issue và bảng phân công.

## Kiểm tra bàn giao

Bộ kiểm thử Python chạy trên Windows với Python 3.14.7, SQL Server Express và ODBC Driver 17. Mỗi Sprint dùng một database mới dành riêng cho kiểm thử. Các database thử đã được dọn sau khi chạy.

| Phạm vi | Kết quả |
| --- | --- |
| Sprint 1 | 20/20 kiểm thử pytest đạt sau khi chuyển ba tệp cơ sở dữ liệu về đúng vị trí. |
| Sprint 2 | 51/51 kiểm thử pytest đạt. |
| Sprint 3 | 349/349 kiểm thử pytest đạt, gồm dữ liệu mẫu, giao dịch đồng thời và giao diện. |
| Sprint 4 Final | 396/396 kiểm thử pytest đạt. Kiểm tra riêng xác nhận đăng ký 90 API và trang đăng nhập trả HTTP 200. |
| Nâng cấp database Sprint 3 lên Sprint 4 | Cơ sở dữ liệu thử nhận các bảng và sáu quyền Sprint 4. Chạy lại script quyền hai lần vẫn thành công và giữ quyền tùy chỉnh có sẵn. |
| JavaScript Sprint 4 | 13/13 kiểm thử có sẵn về đăng nhập, lỗi API, thanh toán và đồng bộ thực đơn đạt. Đường dẫn của bộ kiểm thử lưu trữ được điều chỉnh tại bản chạy tạm để trỏ đến cấu trúc mới. |

Script ánh xạ login SQL Server được rà soát mã nguồn. Lần bàn giao này không chạy script đó trên cơ sở dữ liệu thật.

## Tài liệu bàn giao

- [Bảng phân công chi tiết](PHAN_CONG_4_SPRINT.md) liên kết tới từng Issue, ghi mục tiêu, nhiệm vụ, tiêu chí, kết quả, bàn giao và tồn đọng theo Sprint.
- [File TXT nội dung 12 slide](NOI_DUNG_THUYET_TRINH.txt) gồm khảo sát đề xuất, Use Case, Product Backlog và phần AI cho từng thành viên trong mỗi Sprint. Phần đề xuất được ghi rõ trong file.
- [README của bản Final](../README.md) hướng dẫn cài đặt, cơ sở dữ liệu, chạy ứng dụng và kiểm thử.

Bản Final ghi nhận giao dịch thẻ và chuyển khoản trong hệ thống. Chức năng tiêu hao theo đơn được thực hiện qua màn hình kho. Kết nối cổng thanh toán và tự động ghi nhận tiêu hao trong luồng bán hàng là hướng phát triển tiếp.
