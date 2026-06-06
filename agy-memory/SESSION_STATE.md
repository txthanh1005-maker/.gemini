## Goal
[ĐÃ HOÀN THÀNH] Rà soát và kiện toàn cấu trúc hệ thống Antigravity CLI (.gemini), thiết lập cơ chế bộ nhớ sạch (Clean Memory Architecture) và quy tắc an toàn (Anti-Amnesia). Sẵn sàng cho các dự án mới.

## Constraints
- Phải tuân thủ quy tắc quản lý bộ nhớ tại `skills/manage-memory/SKILL.md` (bao gồm Luật Anti-Amnesia: Bắt buộc đọc file cũ trước khi ghi).
- `SESSION_STATE.md` phải là "Supreme Source of Truth" và được lưu độc quyền tại thư mục `agy-memory/`.
- Tất cả giao tiếp trong tương lai tuân thủ nghiêm ngặt quy trình 6 bước (Gated Workflow) và nguyên tắc HITL (Human-in-the-loop).

## Progress & Changelog
- Đã đọc và phân tích toàn bộ cấu trúc thư mục `C:\Users\Admin\.gemini`.
- Đã di chuyển/khởi tạo bộ nhớ sang thư mục `agy-memory` theo chỉ định của User và tạo `changelog.md` để ghi nhận.
- [BẢN VÁ QUAN TRỌNG]: Đã vá lỗi Split-Brain bằng cách đồng bộ 4 đường dẫn cũ trong file lõi `gemini.md` về `agy-memory/SESSION_STATE.md`.
- [BẢN VÁ QUAN TRỌNG]: Bổ sung luật **Anti-Amnesia** vào `skills/manage-memory/SKILL.md` (ép buộc Agent đọc lịch sử trước khi ghi đè) sau khi User phát hiện lỗ hổng logic mất trí nhớ.
- Đã hoàn tất Đợt Đánh giá Kiến trúc Toàn diện (Comprehensive Architecture Review) bởi Sub-Agent `system_architect`. Kết luận: Luồng công việc, Cơ chế bộ nhớ và Tổ chức Kỹ năng đều đạt trạng thái lý tưởng và an toàn tuyệt đối.

## Key Decisions
- Xây dựng bản đồ tư duy về quy trình vận hành gồm 6 bước.
- Bất kỳ dự án mới nào liên quan đến Electrical Engineering & Grid Stability đều phải tuân thủ nghiêm ngặt quy trình phê duyệt này.
- Ngăn cấm tuyệt đối việc Maker tự kiểm tra chéo (Cross-Review), bắt buộc phải gọi Reviewers ở Bước 4.

## Next Steps
- Bắt đầu phiên làm việc mới: Chờ đợi yêu cầu hoặc dự án cụ thể từ người dùng (Trịnh Xuân Thành).

## Critical Context
- Antigravity CLI (.gemini) hoạt động như một "Hệ điều hành Agentic" phân quyền chặt chẽ, không phải Chatbot. Mọi thao tác có tính phá hủy (Level 3) đều phải chờ xác nhận (HITL).
- Các cập nhật tương lai sẽ tiếp tục được nối vào tệp này thông qua kỹ năng `manage-memory`.

## Folder Structure Summary
Dưới đây là sơ đồ chức năng của các thư mục/tệp quan trọng trong `.gemini` để dễ dàng tra cứu:

**1. Kiến trúc luồng công việc (Workflow Architecture):**
- **`agents/`**: Định nghĩa vai trò của các Sub-Agent (Makers và Reviewers).
- **`rules/`**: Chứa các quy định cốt lõi như phân luồng (`routing.md`), và giao tiếp (`interaction_protocol.md`).
- **`skills/`**: Các kỹ năng chuyên biệt (tool-sets) cho từng bước quy trình (vd: `manage-memory`).
- **`gemini.md`**: File cấu hình tổng thể định nghĩa bản nguyên tắc hoạt động (6-step gated workflow).

**2. Không gian làm việc & Dữ liệu (Workspace & Data):**
- **`agy-memory/`**: Nơi lưu trữ Nguồn sự thật tối thượng `SESSION_STATE.md` và nhật ký `changelog.md`.
- **`workspace/`**: Không gian làm việc chứa tài liệu dự án tĩnh (`Idea.md`, `ACTION_PLAN.md`) và mã nguồn trung gian.
- **`commands/`**: Các lệnh kịch bản (batch scripts) cho người dùng thao tác thủ công (vd: `save-memory.bat`).

**3. Lõi thực thi hệ thống (Antigravity Harness & Engine):**
- **`antigravity/` & `antigravity-cli/`**: Lõi động cơ (Execution Harness), chứa "bộ não" (brain), bộ nhớ hội thoại (conversations), vùng đệm (scratch), và hệ thống tri thức (knowledge).
- **`config/`**: Các thiết lập mở rộng và Plugins (ví dụ như Plugin Science chuyên dùng).
- **`Trạng thái hệ thống (State Files)`**: Các tệp `projects.json`, `settings.json`, `state.json` và `oauth_creds.json` chịu trách nhiệm thiết lập môi trường, xác thực và điều phối dự án.

## Asset Pointers
- file:///C:/Users/Admin/.gemini/agy-memory/SESSION_STATE.md
- file:///C:/Users/Admin/.gemini/agy-memory/changelog.md
