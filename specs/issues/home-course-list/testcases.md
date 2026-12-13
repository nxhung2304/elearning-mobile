# Home / Course list — Test cases

## Related
- [Original issue](./issue.md)
- [Investigation](./investigate.md)
- [Implementation plan](./implement.md)
- [Flow](./flow.md)

Dữ liệu mẫu cho test: các response trong [specs/api/courses.md](../../api/courses.md). Các debug trigger tạm (`[DEBUG-paging]`, `[DEBUG-refresh]`) đã gỡ ngày 2026-12-13; các cách mô phỏng dự kiến ghi ở cuối file.

## Test tự động (unit, widget, mock)

### Model và dữ liệu
- [x] Parse khoá học mẫu: `price` là chuỗi `"99.99"`, `level` là tên `"beginner"`.
  - Kết quả 2026-12-13: đạt bằng test tự động (`test/features/home/data/data_sources/course_remote_data_source_test.dart`), response mẫu lấy từ `specs/api/courses.md`. Chạy trên a48d799 kèm thay đổi chưa commit.
  - Kết quả 2026-11-14: FAIL khi chạy app thật (code chưa commit, trên 6c18e66). `Course.price` khai báo `num` nên `json['price'] as num` lỗi với chuỗi `"99.99"` (`course.g.dart:14`).
  - Đã sửa 2026-11-14: thêm `@JsonKey(fromJson: double.parse)` cho `price` (`course.dart:13`), code sinh ra thành `double.parse(json['price'] as String)`. Chưa commit, chưa chạy lại trên app.
- [x] `teacher.name` là `null` không làm lỗi parse.
  - Kết quả 2026-12-13: đạt bằng test tự động (`test/features/home/data/data_sources/course_remote_data_source_test.dart`), response mẫu lấy từ `specs/api/courses.md`. Chạy trên a48d799 kèm thay đổi chưa commit.
- [x] Giá `"0.0"` hiển thị "Free"; `"99.99"` hiển thị đúng giá.
  - Kết quả 2026-12-06: đạt theo đọc code `course_list_item.dart:21,79` (price == 0 thì Free, còn lại `toStringAsFixed(2)`); chưa chạy test/app, a48d799.
- [x] Đổi cấp độ tên sang số để lọc: beginner 0, intermediate 1, advanced 2.
  - Kết quả 2026-12-13: đạt bằng test tự động (`test/features/home/data/data_sources/course_remote_data_source_test.dart`), response mẫu lấy từ `specs/api/courses.md`. Chạy trên a48d799 kèm thay đổi chưa commit.
- [x] Parse `meta` (`page`, `per_page`, `total_pages`, `total_count`).
  - Kết quả 2026-12-13: đạt bằng test tự động (`test/features/home/data/data_sources/course_remote_data_source_test.dart`), response mẫu lấy từ `specs/api/courses.md`. Chạy trên a48d799 kèm thay đổi chưa commit.
- [x] Parse danh mục; chỉ lấy danh mục gốc khi `parent_id` là `null`.
  - Kết quả 2026-12-13: ban đầu FAIL (`course_categories_provider.dart` không lọc, test mong [2, 1] thực tế [3, 2, 1]); đã sửa bằng `where((category) => category.parentId == null)`, test tự động đạt (`course_categories_provider_test.dart`). Chưa commit; chưa chạy lại trên app.

### Gọi API (mock)
- [x] Tham số gửi đúng tên: `page`, `q[category_id_eq]`, `q[level_eq]` (số), `q[title_i_cont]`.
  - Kết quả 2026-12-13: đạt bằng test tự động (`test/features/home/data/data_sources/course_remote_data_source_test.dart`), response mẫu lấy từ `specs/api/courses.md`. Chạy trên a48d799 kèm thay đổi chưa commit.
  - Kết quả 2026-12-06: 3 tham số lọc đạt theo đọc code (`course_remote_data_source.dart:54-56`). `page`: ban đầu repository không truyền `page` xuống data source nên mọi request là `page=1` (thấy trong log máy thật); sau khi sửa, người dùng báo tải thêm hoạt động. Chưa có log từng trang và chưa có test tự động nên chưa tick.
- [x] Không gửi tham số của bộ lọc đang trống.
  - Kết quả 2026-12-06: đạt theo đọc code, dùng null-aware `?title`, `?category?.id`, `?level?.apiValue` (`course_remote_data_source.dart:54-56`); chưa chạy test, a48d799.
- [ ] Lỗi 401 thành lỗi chưa đăng nhập; lỗi 422 thành lỗi tham số; mất mạng thành lỗi mạng.
  - Ghi chú 2026-12-13: test data source đã phủ phần data source trả về lỗi mà `ApiClient` ném (chưa đăng nhập, mất mạng); phần `ApiClient` đổi lỗi HTTP thành các loại lỗi chưa có test nên chưa tick.
- [x] Trang vượt cuối (`data: []` kèm `meta`) không gây lỗi.
  - Kết quả 2026-12-13: đạt bằng test tự động (`test/features/home/data/data_sources/course_remote_data_source_test.dart`), response mẫu lấy từ `specs/api/courses.md`. Chạy trên a48d799 kèm thay đổi chưa commit.

### Bộ điều khiển (controller)
- [x] Tải lần đầu thành công: có danh sách, trang 1.
  - Kết quả 2026-12-13: đạt bằng test tự động (`test/features/home/presentation/controllers/courses_controller_test.dart`), response mẫu lấy từ `specs/api/courses.md`. Chạy trên a48d799 kèm thay đổi chưa commit.
- [ ] Tải lần đầu, danh sách rỗng, không có bộ lọc: trạng thái "chưa có khoá học".
- [ ] Tải lần đầu, danh sách rỗng, đang có bộ lọc: trạng thái "không có kết quả".
- [x] Tải lần đầu lỗi: trạng thái lỗi toàn màn hình, thử lại tải lại trang 1.
  - Kết quả 2026-12-13: đạt bằng test tự động (`test/features/home/presentation/controllers/courses_controller_test.dart`), response mẫu lấy từ `specs/api/courses.md`. Chạy trên a48d799 kèm thay đổi chưa commit.
- [x] Tải thêm nối thêm vào danh sách; dừng khi `page` bằng `total_pages`.
  - Kết quả 2026-12-13: đạt bằng test tự động (`test/features/home/presentation/controllers/courses_controller_test.dart`), response mẫu lấy từ `specs/api/courses.md`. Chạy trên a48d799 kèm thay đổi chưa commit.
- [x] Tải thêm lỗi: giữ nguyên danh sách đã có, hiện dòng thử lại; thử lại tải đúng trang đang lỗi.
  - Kết quả 2026-12-06: đạt, người dùng chạy trên app với debug ép lỗi trang 2 lần đầu: dòng "Không tải thêm được. Thử lại" hiện, danh sách giữ nguyên. Chạy trên a48d799 kèm thay đổi chưa commit.
- [x] Không gọi tải thêm khi đang tải (gọi hai lần liên tiếp chỉ ra một yêu cầu).
  - Kết quả 2026-12-13: đạt bằng test tự động (`test/features/home/presentation/controllers/courses_controller_test.dart`), response mẫu lấy từ `specs/api/courses.md`. Chạy trên a48d799 kèm thay đổi chưa commit.
- [x] Tải thêm lỗi rồi thử lại thành công: danh sách nối đúng trang, không lặp và không mất item.
  - Kết quả 2026-12-06: đạt, người dùng chạy trên app (ép lỗi trang 2 lần đầu, bấm Thử lại thì tải đúng trang 2). Thay đổi chưa commit; chưa có test tự động.
- [x] Hết trang (`page` bằng `total_pages`): cuộn tới cuối không gọi API.
  - Kết quả 2026-12-13: đạt bằng test tự động (`test/features/home/presentation/controllers/courses_controller_test.dart`), response mẫu lấy từ `specs/api/courses.md`. Chạy trên a48d799 kèm thay đổi chưa commit.
- [ ] Kéo để làm mới: giữ danh sách cũ trong lúc tải, thành công thì thay bằng dữ liệu mới và về trang 1.
- [x] Kéo để làm mới lỗi: giữ nguyên danh sách cũ, hiện thanh thông báo có nút Thử lại.
  - Kết quả 2026-12-13: đạt, người dùng chạy trên app với nút debug ép lỗi lần tải trang 1 kế tiếp; danh sách cũ còn nguyên. Chạy trên a48d799 kèm thay đổi chưa commit; chưa có test tự động.
- [x] Đổi bộ lọc: về trang 1, hiện trạng thái đang tải lần đầu.
  - Kết quả 2026-12-13: đạt bằng test tự động (`test/features/home/presentation/controllers/courses_controller_test.dart`), response mẫu lấy từ `specs/api/courses.md`. Chạy trên a48d799 kèm thay đổi chưa commit.
- [x] Đổi bộ lọc khi yêu cầu cũ chưa xong: kết quả của yêu cầu cũ về muộn không được ghi đè kết quả mới.
  - Kết quả 2026-12-13: ban đầu FAIL ('old' ghi đè 'new'); đã sửa bằng `_latestRequestId` trong `courses_controller.dart`, test tự động đạt (`courses_controller_test.dart`, nhóm 'stale responses'). Chưa commit; chưa chạy lại trên app.
- [x] Đổi bộ lọc khi đang tải thêm: bỏ kết quả của yêu cầu tải thêm cũ, về trang 1.
  - Kết quả 2026-12-13: ban đầu FAIL; đã sửa cùng cơ chế `_latestRequestId`, test tự động đạt. Chưa commit; chưa chạy lại trên app.
- [ ] Đổi danh mục hoặc cấp độ gửi yêu cầu ngay, không chờ debounce.
- [x] Gõ tìm kiếm: chỉ gửi một yêu cầu cho giá trị cuối sau ~400ms.
  - Kết quả 2026-12-13: đạt, người dùng chạy trên app sau khi thêm `Debouncer` (`lib/core/debouncer.dart`, 400ms) vào `course_search_bar.dart`; bấm Xoá và Enter huỷ timer đang chờ. Chạy trên a48d799 kèm thay đổi chưa commit; chưa có test tự động.
- [x] Xoá bộ lọc: về danh sách đầy đủ, trang 1.
  - Kết quả 2026-12-13: đạt bằng test tự động (`test/features/home/presentation/controllers/courses_controller_test.dart`), response mẫu lấy từ `specs/api/courses.md`. Chạy trên a48d799 kèm thay đổi chưa commit.
- [ ] Từ trạng thái trống, không có kết quả, lỗi trang đầu: đổi bộ lọc hoặc bấm thử lại chuyển sang đang tải lần đầu.
- [ ] Yêu cầu quá 10 giây (theo `api_client.dart`) trả về lỗi mạng, và controller chuyển sang trạng thái lỗi tương ứng (lỗi trang đầu hoặc lỗi tải thêm).
- [x] Bộ lọc còn nguyên sau khi rời và quay lại màn (provider không bị huỷ).
  - Kết quả 2026-12-13: đạt, người dùng chuyển tab rồi quay lại trên app, bộ lọc còn nguyên. Chạy trên a48d799 kèm thay đổi chưa commit; chưa có test tự động.

### Giao diện (widget)
- [x] Mỗi trạng thái hiển thị đúng: đang tải, trống, không có kết quả, lỗi trang đầu, lỗi tải thêm.
  - Kết quả 2026-12-13: đạt, người dùng chạy tay trên app. Chạy trên a48d799 kèm thay đổi chưa commit; chưa có test tự động.
- [x] Chọn danh mục trong bảng Danh mục và chọn cấp độ trong bảng Cấp độ cập nhật bộ lọc; nút hiển thị đúng giá trị đang chọn.
  - Kết quả 2026-12-13: đạt, người dùng chạy trên app (hai sheet, chip hiện đúng giá trị, xoá bộ lọc đưa về mặc định). Chạy trên a48d799 kèm thay đổi chưa commit; chưa có test tự động.
- [x] Thẻ khoá học hiển thị đủ: tên, giáo viên (có dự phòng khi thiếu tên), danh mục, cấp độ, số bài, giá.
  - Kết quả 2026-12-06: đạt theo đọc code `course_list_item.dart:20,65,74,79` (giáo viên dự phòng 'Chưa có tên giáo viên'); chưa chạy app, a48d799.
- [x] Chạm vào thẻ không làm gì (không điều hướng).
  - Kết quả 2026-12-06: đạt theo đọc code, `course_list_item.dart` không có InkWell/GestureDetector/onTap; chưa chạy app, a48d799.
- [x] Kéo làm mới lỗi: hiện thanh thông báo có nút Thử lại; bấm Thử lại gọi API lại.
  - Kết quả 2026-12-13: đạt, người dùng báo ổn sau khi chạy trên app (snackbar kiểu app: nền ink, nút Thử lại). Chạy trên a48d799 kèm thay đổi chưa commit; chưa có test tự động.
- [ ] Vùng chạm của chip, nút, dòng thử lại không nhỏ hơn 48dp.

## Test cần máy thật hoặc môi trường thật
- [x] Gọi API thật với token thật: danh sách khớp dữ liệu backend.
  - Kết quả 2026-12-13: đạt, người dùng chạy trên app với API thật. Chạy trên a48d799 kèm thay đổi chưa commit; chưa có test tự động.
- [x] Chọn danh mục cha: hiện cả khoá học của danh mục con (mẫu: danh mục 1 gồm khoá ở danh mục 3).
  - Kết quả 2026-12-13: đạt, người dùng chạy trên app với API thật (dữ liệu seed backend). Chạy trên a48d799 kèm thay đổi chưa commit; chưa có test tự động.
- [ ] Token hết hạn giữa chừng: tự làm mới token và tải tiếp, không văng ra màn đăng nhập.
- [x] Kiểm chứng `q[level_eq]` với tên (ví dụ `advanced`): backend ghi là bị coi như 0, chưa kiểm chứng.
  - Kết quả 2026-11-14: gửi tên (`beginner`, `intermediate`) hoặc nhãn tiếng Việt → `422 invalid_params`, không bị coi như 0 (curl tới server dev). `q[level_eq]=` rỗng không bị 422. Màn Home đã đổi sang gửi số qua `CourseLevel.apiValue`, chưa commit, chưa test lại trên app.
- [ ] Kiểm chứng `q[level_eq]=9`: spec backend mâu thuẫn (Notes: không lỗi; mẫu: 422).
- [ ] Cử chỉ kéo làm mới và cuộn vô hạn có mượt trên máy thật, kích hoạt đúng lúc gần cuối danh sách.
- [ ] Bàn phím mở: bố cục không vỡ, thanh tab ẩn đúng.
- [x] Bật chế độ máy bay: trang đầu hiện lỗi mạng, tải thêm hiện dòng thử lại.
  - Kết quả 2026-12-13: đạt, người dùng thử trên máy thật. Chạy trên a48d799 kèm thay đổi chưa commit; chưa có test tự động.
  - Kết quả 2026-12-13 (lần 2): đạt sau khi tắt tự thử lại của Riverpod (`retry: (_, _) => null` trong `lib/main.dart`). Trước đó mở app lúc mất mạng chỉ hiện khung chờ khoảng 40 giây (11 lần gọi API, đo bằng test). Người dùng mở app khi mất mạng thì thấy lỗi ngay. Chưa commit.
- [ ] Mạng chậm: hiện trạng thái đang tải đủ lâu để thấy được.
- [ ] Đổi tab rồi quay lại: giữ bộ lọc và vị trí cuộn; tắt app mở lại: bộ lọc mất.
- [ ] Thanh tab dưới trên iOS và Android khác wireframe vì app chưa có theme (xem `specs/rules/design.md`).

## Cách mô phỏng dự kiến (thêm sau khi có code)
Các mục dưới đây giúp không phải dựng backend lỗi. Dùng tiền tố `[DEBUG-home-list]` và gỡ trước khi commit.
- Ép repository trả lỗi trang đầu, lỗi tải thêm, danh sách rỗng, danh sách rỗng khi có bộ lọc: một công tắc hằng số.
- Làm chậm repository vài giây để xem trạng thái đang tải.
- Ép `teacher.name` là `null` và giá `"0.0"` trong dữ liệu giả.

Không mô phỏng được bằng mã, cần máy thật hoặc dịch vụ thật: token hết hạn, cử chỉ kéo và cuộn, chế độ máy bay, bàn phím thật, giao diện iOS và Android, dữ liệu backend thật.
