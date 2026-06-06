# Architectural Changelog

## [2026-06-06] - Chuyển vị trí lưu trữ Session Memory (Nguồn sự thật tối thượng)
**Thay đổi:**
- Chuyển `SESSION_STATE.md` từ thư mục mặc định `workspace/` sang thư mục chuyên trách `agy-memory/`.
- Sửa đổi kỹ năng `manage-memory` và `using-agent-skills` để mọi Agent trong hệ thống trỏ về đúng thư mục mới.

**Lý do thay đổi (Why):**
- Đề xuất của User để tách biệt bộ nhớ phiên điều khiển (Session Memory) ra khỏi không gian làm việc của dự án (`workspace/`).
- `workspace/` là nơi chứa mã nguồn, tài liệu dự án (`Idea.md`, `ACTION_PLAN.md`) và các tệp dữ liệu trung gian. Việc giữ `SESSION_STATE.md` chung ở đó dễ gây nhiễu và lẫn lộn về vai trò của file.
- Việc tạo `agy-memory` mang lại cấu trúc tường minh hơn (Clean Architecture) cho hệ thống Antigravity CLI.
