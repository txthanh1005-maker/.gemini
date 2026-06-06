# Architectural Changelog

## [2026-06-06] - Chuyển vị trí lưu trữ Session Memory (Nguồn sự thật tối thượng)
**Thay đổi:**
- Chuyển `SESSION_STATE.md` từ thư mục mặc định `workspace/` sang thư mục chuyên trách `agy-memory/`.
- Sửa đổi kỹ năng `manage-memory` và `using-agent-skills` để mọi Agent trong hệ thống trỏ về đúng thư mục mới.

**Lý do thay đổi (Why):**
- Đề xuất của User để tách biệt bộ nhớ phiên điều khiển (Session Memory) ra khỏi không gian làm việc của dự án (`workspace/`).
- `workspace/` là nơi chứa mã nguồn, tài liệu dự án (`Idea.md`, `ACTION_PLAN.md`) và các tệp dữ liệu trung gian. Việc giữ `SESSION_STATE.md` chung ở đó dễ gây nhiễu và lẫn lộn về vai trò của file.
- Việc tạo `agy-memory` mang lại cấu trúc tường minh hơn (Clean Architecture) cho hệ thống Antigravity CLI.

## [2026-06-06] - Nâng cấp Kiến trúc Hướng Ý định (Intent-Driven Architecture & Living Spec)
**Thay đổi:**
- Gỡ bỏ quy tắc "Idea.md remains frozen" trong `gemini.md` (Bước 1 và Bước 5).
- Tái định nghĩa `SESSION_STATE.md` là Ý định Toàn cục (Global Intent) / Nguồn sự thật tối thượng.
- Tái định nghĩa `Idea.md` là Đặc tả Sống (Living Spec), được quyền thay đổi linh hoạt theo thực tế.
- Bổ sung Vòng lặp phản hồi (The Feedback Loop): Tự động cập nhật hai chiều giữa `Idea.md` (khi sửa cấu trúc/pivot) và `SESSION_STATE.md` (để tóm tắt lại ý định mới).

**Lý do thay đổi (Why):**
- Tránh việc `Idea.md` bị lỗi thời (outdated) và xa rời thực tế dự án sau nhiều bước thực thi.
- Cho phép hệ thống linh hoạt thay đổi (pivot) khi gặp lỗi tư duy hệ thống (Core/Systemic Error), trong khi vẫn duy trì được định hướng chung của dự án thông qua `SESSION_STATE.md`.

## [2026-06-06] - Vá lỗi Kiến trúc và Thiết lập Máy Trạng Thái (Fail-Safe HITL)
**Thay đổi:**
- Tái định nghĩa quy trình trong `ACTION_PLAN.md` thành một Máy Trạng Thái (Finite State Machine) gồm 4 nấc: `TODO` -> `IMPLEMENTING` -> `NEEDS_REVIEW` -> `DONE`.
- Cắt bỏ quyền "tự động giao tiếp và sửa lỗi" giữa Meta-Agent và Maker.
- Áp dụng nguyên tắc Human-In-The-Loop (HITL) Tuyệt đối: Dừng hệ thống khẩn cấp và gọi lệnh báo cáo ngay lập tức cho người dùng (User) nếu phát hiện BẤT KỲ lỗi nào ở Bước 4.
- Bắt buộc sự đồng thuận 100% (ALL PASS) từ tất cả các Reviewers tham gia mới được kích hoạt trạng thái hoàn thành.
- Tích hợp logic xử lý lỗi cho môi trường Test Tự động (`pytest`).

**Lý do thay đổi (Why):**
- Giải quyết dứt điểm rủi ro "Nhảy cóc kiểm duyệt" (Bypass Review) do thiên kiến hoàn thành sớm của Meta-Agent.
- Xóa sổ hội chứng quên đếm số vòng lặp (Amnesia in Loop Counting) và xung đột đồng thuận song song (Parallel Consensus Conflict) của LLM.
- Chuyển hóa hệ thống từ mô hình "Tự trị mù quáng" sang mô hình "An toàn tuyệt đối (Bulletproof/Fail-Safe)", ngăn chặn hoàn toàn rủi ro lặp vô hạn (Infinite Loop) và sai số hệ thống.
