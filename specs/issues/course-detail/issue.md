# Course detail

## Related
- [Handoff to backend](./handoff-backend.md)
- [Home / Course list](../home-course-list/issue.md)

- Review: Approved
- GitHub Issue: (chưa tạo)

---

## Mô tả
Làm màn hình chi tiết khoá học: mở khi chạm vào một khoá học ở Home, hiển thị thông tin khoá học, danh sách section và bài học, và nút Enroll để học viên đăng ký khoá học.
Backend chưa có API cho mobile (chi tiết khoá học và đăng ký khoá học), nên task này bị chặn cho tới khi có API (xem phần Phụ thuộc).

## Thiết kế
- Chưa có wireframe. Cần vẽ vào `specs/designs/course-detail/` theo `specs/designs/roadmap.md` (màn số 1), mỗi trạng thái một file.
- Quy tắc thiết kế chung: `specs/rules/design.md`. Dùng lại thành phần đã có ở Home (khối trạng thái trống / lỗi, skeleton).

## Phạm vi
- Mở từ Home: chạm vào một khoá học trong danh sách thì sang màn chi tiết của khoá đó.
- Thông tin khoá học: tên, mô tả, giáo viên, danh mục, cấp độ, số bài học, giá (giá 0 hiển thị "Free").
- Danh sách section theo thứ tự, mỗi section có các bài học theo thứ tự (tên bài, loại bài: video / văn bản / kết hợp, thời lượng nếu có).
- Chỉ hiện bài học đã xuất bản. Khi chưa đăng ký: bài không phải học thử hiện biểu tượng khoá; bài học thử không có khoá.
- Nút Enroll khi chưa đăng ký; sau khi đăng ký thành công, nút đổi sang trạng thái đã đăng ký và bỏ biểu tượng khoá trên các bài học.
- Chạm vào bài học chưa làm gì (làm ở task Lesson player).

## Trạng thái giao diện
- Đang tải: hiện skeleton.
- Lỗi khi tải: hiện lỗi toàn màn hình kèm nút thử lại.
- Khoá học chưa có section / bài học nào: hiện thông báo trống trong phần nội dung.
- Đang đăng ký: nút Enroll hiện đang xử lý, không bấm lại được.
- Đăng ký lỗi: giữ nguyên trạng thái chưa đăng ký và hiện thông báo lỗi.
- Đã đăng ký / chưa đăng ký.

## Tiêu chí hoàn thành
- [ ] Có wireframe cho các trạng thái ở trên và đã được duyệt.
- [ ] Chạm khoá học ở Home mở đúng màn chi tiết của khoá đó.
- [ ] Thông tin khoá học, section và bài học hiển thị đúng dữ liệu và thứ tự từ API thật.
- [ ] Bài học có khoá / không khoá đúng theo trạng thái đăng ký và cờ học thử.
- [ ] Bấm Enroll đăng ký thành công thì màn đổi sang đã đăng ký mà không cần tải lại thủ công; mở lại màn vẫn thấy đã đăng ký.
- [ ] Đủ các trạng thái: đang tải, lỗi tải, không có nội dung, đang đăng ký, đăng ký lỗi.
- [ ] Có test cho phần dữ liệu và bộ điều khiển, dùng response mẫu thật.

## Ngoài phạm vi
- Mở và xem bài học (task Lesson player), file đính kèm (task Lesson resources).
- Huỷ đăng ký, thanh toán cho khoá có phí.
- Tiến độ học (task Course progress).

## Phụ thuộc
- Wireframe Course detail (chưa vẽ).
- Backend: API chi tiết khoá học (kèm section, bài học, trạng thái đăng ký của người dùng) và API đăng ký khoá học. Chưa có, chưa có issue. Brief cho backend: [handoff-backend.md](./handoff-backend.md).
- Task Home / Course list (danh sách khoá học để chạm vào).

## Ghi chú
- Phía web hiện cho đăng ký khoá học không kiểm tra giá (chưa có thanh toán), nên khoá có phí vẫn đăng ký được. Cần backend chốt lại cho API.
- Trong backend story, API đăng ký nằm ở mục "Week 24-25 | API Full", sau mục API khoá học / section / bài học. Nếu backend làm theo thứ tự đó thì phần Enroll sẽ xong muộn hơn phần hiển thị.
