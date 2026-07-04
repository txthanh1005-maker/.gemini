## Goal
[ĐÃ HOÀN THÀNH] Nâng cấp hệ thống sang Kiến trúc Hướng Ý định (Intent-Driven Architecture), phân tầng rõ rệt giữa Global Intent (`SESSION_STATE.md`) và Living Spec (`Idea.md`).
[ĐÃ HOÀN THÀNH] Thiết lập kiến trúc Máy Trạng Thế (Finite State Machine) và mô hình Fail-Safe HITL để chống lỗi vòng lặp (Deadlock/Amnesia) và ngăn chặn AI vượt quyền.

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
- **[VÁ LỖI KIẾN TRÚC & BULLETPROOFING]**:
  - Áp dụng thành công Task Lifecycle 4 trạng thái, khóa chặt lỗ hổng "nhảy cóc" Bước 4.
  - Xóa bỏ quyền tự sửa lỗi vòng lặp của Meta-Agent (loại trừ tận gốc hội chứng Amnesia).
  - Tích hợp điều kiện Test Tự Động (Automated Tests logic).
  - Bắt buộc đồng thuận tuyệt đối (100% ALL PASS) từ toàn bộ Reviewer tham gia.
- **[CẬP NHẬT CẤU HÌNH]**:
  - Đã thiết lập hệ thống phân cấp quân đội (Tư lệnh, Tham mưu trưởng, Sĩ quan chiến đấu, Sĩ quan kiểm sát) và cập nhật cách xưng hô của người dùng thành "Tư lệnh" (Chỉ huy tối cao) trong tệp [gemini.md](file:///C:/Users/Admin/.gemini/gemini.md).
  - Đã cập nhật tệp [interaction_protocol.md](file:///C:/Users/Admin/.gemini/rules/interaction_protocol.md) để đồng bộ hóa quy tắc xưng hô quân sự ở lớp vỏ hội thoại.
- **[ĐIỀU CHỈNH THIẾT KẾ BỘ NHỚ DÀI HẠN]**:
  - Nhận chỉ thị từ Tư lệnh: Không sử dụng API Gemini 1.5 bên ngoài trực tiếp trong `mem0ai`.
  - Thiết kế lại quy trình: Sử dụng chính Sub-agent hoặc Meta-Agent của Antigravity CLI làm động cơ trích xuất facts thông qua mô hình đã được CLI cấu hình sẵn.
  - Tích hợp `mem0ai` cục bộ chạy offline sử dụng cơ chế `infer=False` để bypass tầng suy luận tự động của Mem0 và nạp facts trực tiếp.
  - **[BỔ SUNG THAM CHIẾU & PHÂN LOẠI KÝ ỨC]**:
    - Định nghĩa cấu trúc JSON đầu ra cho Sub-agent gồm các trường: `fact`, `category`, `source_ref` (để lưu vết nguồn gốc trong chat history), `action` (để định hình thao tác thêm/sửa/xóa) và `timestamp`.
    - Thiết lập chi tiết bộ lọc prompt cho Sub-agent để định nghĩa chính xác những thông tin dài hạn cần giữ lại và bỏ qua.
  - **[THẨM ĐỊNH TASK 1 & ĐỀ XUẤT PHÂN LOẠI KÉP]**:
    - Sĩ quan Kiểm sát trả về kết quả thẩm định Task 1 với verdict REQUEST CHANGES (phát hiện bài báo Zhou et al. ảo, hằng số D định nghĩa chưa chuẩn vật lý, lệch phân loại category).
    - Tham mưu trưởng đề xuất giải pháp Phân loại kép (Category hệ thống + Subcategory chuyên ngành) để tối ưu hóa lưu trữ và đáp ứng yêu cầu của Tư lệnh.
  - **[CẢI TỔ KIẾN TRÚC V2 (INTENT-DRIVEN V2)]**: (Phiên làm việc hiện tại)
    - Hoàn tất vá 5 lỗ hổng tối ưu hóa Token và chống Deadlock theo chỉ thị của Tư lệnh. Đã cập nhật trực tiếp vào `gemini.md`.
    - Lập "Tiêu chuẩn Phân mảnh Nhiệm vụ" (Task Fission) với cơ chế kích hoạt Tự động/Thủ công.
    - Áp dụng Kiểm duyệt Động (Dynamic Review Routing) thay cho gọi song song.
    - Ban hành "Luật Một Thẻ" (Max Retries = 1) và Luật Ngăn chặn Bế tắc (Deadlock Prevention - ép cung cấp Stack Trace & Snippet trực tiếp).
    - Chuyển lịch lưu Memory sang "Lưu tại Cột mốc lớn" (Milestone-based Memory Sync).
  - **[DỌN DẸP HỆ THỐNG]**: Xóa bỏ hoàn toàn thư mục `history/` chứa 23 dự án cũ theo lệnh Tư lệnh. Xác nhận thư mục `brain/` được bảo vệ tuyệt đối bởi System Protection Boundary, nghiêm cấm xóa/sửa.

## Key Decisions
- Ý định (Intent) là Tối thượng. `SESSION_STATE.md` (Global Intent) > `Idea.md` (Living Spec) > Code (Build).
- Ngăn cấm tuyệt đối việc Maker tự kiểm tra chéo (Cross-Review), bắt buộc phải gọi Reviewers ở Bước 4.
- **Giữ nguyên Máy trạng thái hữu hạn (FSM 4 trạng thái)** trong `ACTION_PLAN.md` để làm "mỏ neo" phục hồi ngữ cảnh nếu hệ thống rớt mạng.
- Ưu tiên An toàn tuyệt đối: Giữ nguyên cổng duyệt `Idea.md` và bắt buộc Review 100% mọi task dù lớn hay nhỏ.
- **Cô lập Ngữ cảnh (Need-to-Know):** Maker và Reviewer sẽ KHÔNG được nhận toàn bộ `SESSION_STATE.md` hay `ACTION_PLAN.md` nữa, mà chỉ nhận phần trích xuất chính xác text liên quan đến nhiệm vụ của họ.
- **Sử dụng Sub-agent nội bộ làm bộ trích xuất facts dài hạn** và ghi trực tiếp vào `mem0ai` cục bộ với `infer=False`.
- **Định hình cấu trúc Ký ức có cấu trúc tham chiếu (References) & Thao tác rõ ràng** (ADD, UPDATE, DELETE).

## Next Steps
- Chờ đợi Tư lệnh ra chỉ thị duyệt phương án Phân loại kép (Category + Subcategory) và cho phép Sĩ quan Trinh sát sửa đổi hoàn thiện Task 1.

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
- **`commands/`**: Kịch bản thao tác thủ công (`save-memory.bat`, `read-memory.bat`).

**3. Lõi thực thi (Antigravity Harness & Engine):**
- **`antigravity/` & `antigravity-cli/`**: Lõi động cơ thực thi.
- **`config/`**: Plugin mở rộng.

## Asset Pointers
- file:///C:/Users/Admin/.gemini/agy-memory/SESSION_STATE.md
- file:///C:/Users/Admin/.gemini/agy-memory/changelog.md
- file:///C:/Users/Admin/.gemini/workspace/Idea.md
- file:///C:/Users/Admin/.gemini/workspace/ACTION_PLAN.md
- file:///C:/Users/Admin/.gemini/gemini.md
