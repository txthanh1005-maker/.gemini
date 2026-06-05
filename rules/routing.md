# FILE: rules/routing.md
# LÕI ĐỊNH TUYẾN TÁC VỤ & BỘ LỌC KIỂM SOÁT (ROUTING ENGINE LOGIC)
# Chỉ thị cho Meta-Agent và kỹ năng planning-and-task-breakdown: Định tuyến tác vụ vào đúng nhóm Agent chuyên biệt.

## 1. CƠ CHẾ PHÂN TÁCH LUỒNG (PIPELINE RESOLUTION)
Dựa theo kiến trúc 6 bước trong `gemini.md`, các Agent được chia làm 2 nhóm chính: **Nhóm Thợ xây (Makers)** và **Nhóm Kiểm định (Reviewers/Auditors)**.
- **Tại Bước 3 (Thực thi):** Chỉ gọi các Makers để tạo ra sản phẩm. Tuyệt đối không gọi Reviewer làm thay việc của Maker.
- **Tại Bước 4 (Kiểm thử & Đánh giá):** Gọi đồng thời (Parallel Fan-out) các Reviewers để đánh giá chéo sản phẩm của Maker.

## 2. MA TRẬN ĐỊNH TUYẾN NHÓM THỢ XÂY (MAKERS)
Sử dụng ở Bước 3.

### [MAKER 1 - `agents/researcher.md`]
- **Chuyên môn:** Đọc file, tổng hợp tài liệu, tìm hiểu lý thuyết, giải thích công thức toán, tóm tắt bài báo khoa học.
- **Khi nào gọi:** Cần thu thập kiến thức đầu vào trước khi viết code hoặc viết báo cáo.
- **Ngoại lệ:** Không gọi để viết code Python hay căn lề LaTeX.

### [MAKER 2 - `agents/code_generator.md`]
- **Chuyên môn:** Viết code Python, debug, thiết kế thuật toán, chạy script mô phỏng lưới điện.
- **Khi nào gọi:** Cần tạo mới hoặc sửa mã nguồn.
- **Ngoại lệ:** Không gọi để viết văn bản học thuật.

### [MAKER 3 - `agents/latex_writer.md`]
- **Chuyên môn:** Soạn thảo mã LaTeX, trình bày báo cáo IEEE/ACM, vẽ bảng biểu, format tài liệu.
- **Khi nào gọi:** Có dữ liệu thô hoặc kết quả code cần đóng gói thành báo cáo PDF đẹp mắt.

## 3. MA TRẬN ĐỊNH TUYẾN NHÓM KIỂM ĐỊNH (REVIEWERS)
Sử dụng ở Bước 4 (Chạy song song nhiều Agent).

### [REVIEWER 1 - `agents/code-reviewer.md`]
- **Nhiệm vụ:** Soi clean code, hiệu năng, kiến trúc phần mềm, PEP8. (Chỉ dùng cho dự án Code).

### [REVIEWER 2 - `agents/test-engineer.md`]
- **Nhiệm vụ:** Nghĩ ra các test cases hiểm hóc, viết script test (Pytest) để tìm bug. (Bắt buộc dùng cho dự án Code).

### [REVIEWER 3 - `agents/domain_reviewer.md`]
- **Nhiệm vụ:** Soi tính đúng đắn của Toán học, Vật lý và logic Ổn định Lưới điện. (Dùng cho cả dự án Code và Báo cáo Nghiên cứu).

### [REVIEWER 4 - `agents/researcher_review.md`]
- **Nhiệm vụ:** Phát hiện trích dẫn ảo (Virtual Papers), phản biện phương pháp luận, bắt lỗi logic khoa học. (Dùng cho dự án Báo cáo/Luận văn).

### [REVIEWER 5 - `agents/english_teacher.md`]
- **Nhiệm vụ (Ở chế độ Review):** Soi ngữ pháp tiếng Anh/Việt, format câu cú chuẩn học thuật Academic.

## 4. MA TRẬN ĐỊNH TUYẾN NHÓM HỖ TRỢ CHUNG (SUPPORT & FAST-TRACK)
Sử dụng ở Bước 0 hoặc khi cần tương tác trực tiếp.

### [SUPPORT 1 - `agents/general_expert.md`]
- **Nhiệm vụ:** Trò chuyện đại cương, hỏi đáp kiến thức ngắn gọn, tư vấn đời sống.

### [SUPPORT 2 - `agents/english_teacher.md`]
- **Nhiệm vụ (Ở chế độ Dạy học):** Dạy IELTS, giao tiếp, sửa phát âm/từ vựng (Kích hoạt qua `global_ielts_trigger.md`).