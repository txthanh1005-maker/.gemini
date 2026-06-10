## Goal
[ĐÃ HOÀN THÀNH] Nâng cấp hệ thống sang Kiến trúc Hướng Ý định (Intent-Driven Architecture), phân tầng rõ rệt giữa Global Intent (`SESSION_STATE.md`) và Living Spec (`Idea.md`).
[ĐÃ HOÀN THÀNH] Thiết lập kiến trúc Máy Trạng Thái (Finite State Machine) và mô hình Fail-Safe HITL để chống lỗi vòng lặp (Deadlock/Amnesia) và ngăn chặn AI vượt quyền.

## Constraints
- Phải tuân thủ quy tắc quản lý bộ nhớ tại `skills/manage-memory/SKILL.md` (bao gồm Luật Anti-Amnesia: Bắt buộc đọc file cũ trước khi ghi).
- **[LUẬT MỚI]** Kiến trúc Hướng Ý định: `SESSION_STATE.md` chứa Tóm tắt Dự án & Ý định cốt lõi. `Idea.md` là Đặc tả Sống (Living Spec).
- **[LUẬT MỚI]** Vòng lặp phản hồi (The Feedback Loop): Nếu User pivot hoặc phát hiện lỗi cấu trúc, hệ thống phải tự động cập nhật/viết lại `Idea.md` và đồng thời tóm tắt sự thay đổi đó ngược lên `SESSION_STATE.md` (Bottom-up Sync). Không bao giờ được "đóng băng" `Idea.md`.
- Tất cả giao tiếp trong tương lai tuân thủ nghiêm ngặt quy trình 6 bước (Gated Workflow) và nguyên tắc HITL.
- **[LUẬT MỚI]** Luồng công việc Máy Trạng Thái (State-Machine): Mọi task bắt buộc qua 4 trạng thái (TODO -> IMPLEMENTING -> NEEDS_REVIEW -> DONE).
- **[LUẬT MỚI]** Cấm Tự duyệt & Bắt buộc HITL khi có lỗi: Cấm hoàn toàn Meta-Agent tự cho phép Maker sửa lỗi. Mọi lỗi do Reviewer phát hiện đều phải được báo cáo ngay lập tức cho User (Con người) để xử lý. Đồng thuận 100% từ TẤT CẢ Reviewer mới được xem là PASS.

## Progress & Changelog
- Đã đọc và phân tích toàn bộ cấu trúc thư mục `C:\Users\Admin\.gemini`.
- Đã vá lỗi Split-Brain bằng cách đồng bộ 4 đường dẫn cũ trong file lõi `gemini.md` về `agy-memory/SESSION_STATE.md`.
- Đã bổ sung luật **Anti-Amnesia** vào `manage-memory` (ép buộc Agent đọc lịch sử trước khi ghi đè).
- Đã hoàn tất Đợt Đánh giá Kiến trúc Toàn diện (Comprehensive Architecture Review).
- **[NÂNG CẤP KIẾN TRÚC LỚN]**: Chuyển đổi hệ thống sang mô hình Intent-Driven. Cập nhật thành công Bước 1 và Bước 5 trong `gemini.md` thông qua `system_architect`.
- **[VÁ LỖI KIẾN TRÚC & BULLETPROOFING]**: (Phiên làm việc hiện tại)
  - Áp dụng thành công Task Lifecycle 4 trạng thái, khóa chặt lỗ hổng "nhảy cóc" Bước 4.
  - Xóa bỏ quyền tự sửa lỗi vòng lặp của Meta-Agent (loại trừ tận gốc hội chứng Amnesia).
  - Tích hợp điều kiện Test Tự Động (Automated Tests logic).
  - Bắt buộc đồng thuận tuyệt đối (100% ALL PASS) từ toàn bộ Reviewer tham gia.
- **[CẬP NHẬT CẤU HÌNH]**:
  - Đã thiết lập hệ thống phân cấp quân đội (Tư lệnh, Tham mưu trưởng, Sĩ quan chiến đấu, Sĩ quan kiểm sát) và cập nhật cách xưng hô của người dùng thành "Tư lệnh" (Chỉ huy tối cao) trong tệp [gemini.md](file:///C:/Users/Admin/.gemini/gemini.md).

## Key Decisions
- Ý định (Intent) là Tối thượng. `SESSION_STATE.md` (Global Intent) > `Idea.md` (Living Spec) > Code (Build).
- Ngăn cấm tuyệt đối việc Maker tự kiểm tra chéo (Cross-Review), bắt buộc phải gọi Reviewers ở Bước 4.
- Biến đổi `ACTION_PLAN.md` thành một Máy trạng thái hữu hạn (FSM) thay vì checklist nhị phân thông thường.
- Ưu tiên An toàn tuyệt đối (Fail-Safe) thay vì Tự trị (Autonomy): Tước quyền giao tiếp tự động giữa Reviewer và Maker, trao toàn bộ quyền sinh sát ở Bước 5 về cho Human (User).

## Next Steps
- Kiến trúc `gemini.md` đã khép kín 100% và đạt chuẩn Production. Hệ thống ở trạng thái hoàn hảo.
- Chờ đợi yêu cầu hoặc dự án cụ thể từ User để áp dụng luồng Intent-Driven và Fail-Safe Workflow mới.

## Critical Context
- Antigravity CLI (.gemini) hoạt động như một "Hệ điều hành Agentic" phân quyền chặt chẽ. Mọi thao tác có tính phá hủy (Level 3) đều phải chờ xác nhận (HITL).
- Các cập nhật tương lai sẽ tiếp tục được nối vào tệp này thông qua kỹ năng `manage-memory`.

## Folder Structure Summary
Dưới đây là sơ đồ chức năng của các thư mục/tệp quan trọng trong `.gemini`:

**1. Kiến trúc luồng công việc (Workflow Architecture):**
- **`agents/`**: Định nghĩa vai trò của các Sub-Agent (Makers và Reviewers).
- **`rules/`**: Chứa quy định cốt lõi (`routing.md`, `interaction_protocol.md`).
- **`skills/`**: Kỹ năng chuyên biệt (vd: `manage-memory`).
- **`gemini.md`**: File cấu hình tổng thể định nghĩa quy trình 6 bước Intent-Driven.

**2. Không gian làm việc & Dữ liệu (Workspace & Data):**
- **`agy-memory/`**: Nơi lưu trữ Nguồn sự thật tối thượng & Ý định Toàn cục (`SESSION_STATE.md`) và nhật ký (`changelog.md`).
- **`workspace/`**: Chứa Đặc tả Sống (`Idea.md`), `ACTION_PLAN.md` và mã nguồn.
- **`commands/`**: Kịch bản thao tác thủ công (`save-memory.bat`).

**3. Lõi thực thi (Antigravity Harness & Engine):**
- **`antigravity/` & `antigravity-cli/`**: Lõi động cơ thực thi.
- **`config/`**: Plugin mở rộng.

## Asset Pointers
- file:///C:/Users/Admin/.gemini/agy-memory/SESSION_STATE.md
- file:///C:/Users/Admin/.gemini/agy-memory/changelog.md
- file:///C:/Users/Admin/.gemini/workspace/Idea.md
- file:///C:/Users/Admin/.gemini/workspace/ACTION_PLAN.md
- file:///C:/Users/Admin/.gemini/gemini.md
