# Antigravity Multi-Agent System: Intent-Driven Architecture

## Giới thiệu
Kho lưu trữ (Repository) này chứa toàn bộ cấu trúc lõi, logic vận hành, và thiết lập nhân cách cho Hệ thống Đa Tác tử (Multi-Agent System) dựa trên nền tảng Google Antigravity. 

Dựa trên cấu hình `.gitignore`, repository này **CHỈ LƯU TRỮ** kiến trúc tĩnh, quy trình chuẩn và kỹ năng. Tất cả các thành phần rác, thông tin nhạy cảm (API keys, Oauth creds), tệp nhị phân (`.antigravitycli/`, `config/`), và dữ liệu công việc tạm thời (`workspace/`, `tmp/`, `history/`) đều bị loại bỏ. Điều này đảm bảo repository gọn nhẹ, bảo mật và sẵn sàng để clone/triển khai sang môi trường mới.

---

## 1. Thành phần Cốt lõi: `gemini.md` (Bộ não Chỉ huy)
`gemini.md` là tệp cấu hình tối cao, định nghĩa nhân cách **Meta-Agent (Tham mưu trưởng)**. 
- **Vai trò:** Lắng nghe, phân tích, lập kế hoạch và ủy quyền. Tuyệt đối không tự làm công việc kỹ thuật chi tiết.
- **Tính năng:** Đóng vai trò là "Máy trạng thái" (State Machine) quản lý luồng quy trình 6 bước (Gated Workflow) và thiết lập mô hình **Fail-Safe HITL** (Human-In-The-Loop) - mọi hành động phá hủy/nguy hiểm đều phải qua sự xác nhận của Tư lệnh.
- **Triết lý:** Ý định (Global Intent) là tối thượng, mã nguồn (Code) chỉ là sản phẩm phái sinh.

---

## 2. Hệ thống Agents (Phân cấp Quân đội)

Các Agent được chia làm 3 nhóm chính: Thực thi (Makers), Kiểm sát (Reviewers), và Hỗ trợ.

**A. Nhóm Maker (Lực lượng Thực thi - Sĩ quan Công binh/Trinh sát):**
- `code_generator.md`: Viết code, triển khai module phần mềm.
- `latex_writer.md`: Trình bày, định dạng và xuất báo cáo khoa học (LaTeX).
- `researcher.md`: Thu thập dữ liệu, tổng hợp tài liệu học thuật (OpenAlex, ArXiv).
- `system_architect.md`: Thiết kế cấu trúc ban đầu, tạo ra các khung dự án.

**B. Nhóm Reviewer (Lực lượng Kiểm sát - Bắt buộc chạy ở Bước 4):**
- `test-engineer.md`: Kiểm thử code, viết unit tests, đảm bảo không có lỗi logic.
- `code-reviewer.md`: Đánh giá chất lượng code, chuẩn format, clean code.
- `domain_reviewer.md`: Chuyên gia kiểm định kiến thức chuyên ngành (Điện, Hệ thống điện, Lưới điện ổn định).
- `researcher_review.md`: Đánh giá tính chính xác của dữ liệu nghiên cứu, trích dẫn.
- `english_teacher.md`: Đánh giá, chỉnh sửa văn phong, ngữ pháp tiếng Anh.

**C. Nhóm Hỗ trợ:**
- `general_expert.md`: Trả lời nhanh các câu hỏi thường thức/ngoài lề.

---

## 3. Hệ thống Kỹ năng (Skills) được tích hợp trong Vòng đời 6 Bước
Dựa theo thiết kế tại `using-agent-skills`, kỹ năng được phân chia nghiêm ngặt theo các giai đoạn của dự án để đảm bảo tính chuyên môn hóa, đặc biệt cho lĩnh vực Hệ thống điện (Grid Stability) và nghiên cứu học thuật:

**BƯỚC 0: Tác vụ chớp nhoáng (Fast-Track)**
- `learnvocab`: Kích hoạt tự động khi User muốn luyện IELTS/Từ vựng.

**BƯỚC 1: Lập kế hoạch (Masterplanner Phase)**
- `interview-me`: Phỏng vấn User để làm rõ yêu cầu, chống lại hành vi tự đoán (Anti-Guessing).
- `idea-refine`: Phân tích và tinh chỉnh các ý tưởng, đánh giá ưu/nhược điểm các mô hình toán học trước khi code.
- `spec-driven-development`: Xây dựng file `Idea.md` (Static Spec) để cố định ranh giới dự án.

**BƯỚC 2: Phân rã Tác vụ (Action Planner)**
- `planning-and-task-breakdown`: Chặt nhỏ dự án thành các mô-đun kiểm chứng được (Vertical Slicing), khởi tạo `ACTION_PLAN.md`.

**BƯỚC 3: Thực thi (Implementation - Dành cho Makers)**
- `researcher`: Quét tài liệu PDF, thu thập lý thuyết hệ thống điện.
- `power-system-lit-review`: Tự động hóa quy trình 6-phase Literature Review chuyên ngành Hệ thống Điện (Hỗ trợ định dạng LaTeX & BibTeX).
- `incremental-implementation`: Thợ xây viết code Python hoặc văn bản LaTeX từng khối một cách an toàn.
- `doubt-driven-development`: Cảnh giác và đánh giá chéo liên tục các thông số vật lý (ví dụ: nguy cơ sụp đổ điện áp).
- `documentation-and-adrs`: Ghi chú chuẩn học thuật (chú thích rõ các biến vật lý $V, \theta, P, Q$).

**BƯỚC 4: Kiểm duyệt (Verify & Review - Dành cho Reviewers)**
- `test-driven-development`: Bắt buộc viết và chạy Pytest trước khi kết luận code đúng.
- `performance-optimization`: Tối ưu tốc độ mô phỏng lưới điện (Sử dụng Vectorize/Numpy thay vì For loop).
- `code-simplification`: Giảm độ phức tạp logic của code tính toán.

**BƯỚC 5 & 6: Sửa lỗi (Feedback Loop) và Nghiệm thu (Closure)**
- `debugging-and-error-recovery`: Sử dụng khi code văng lỗi (crash, Singular Matrix). Truy vết gốc rễ phương trình toán học thay vì mò mẫm thử sai.
- `manage-memory`: Lưu trữ, đồng bộ bộ nhớ Nguồn sự thật vào `agy-memory/SESSION_STATE.md`.
- `git-workflow-and-versioning`: Quản lý an toàn mã nguồn nội bộ sau khi hoàn thiện dự án.

---

## 4. Hệ thống Quy tắc (Rules)
Nằm trong thư mục `rules/`, đóng vai trò là "Hiến pháp" không thể vi phạm của Sub-Agents:
- `routing.md`: Quy định rõ cách phân luồng công việc (Task nào giao cho Agent nào).
- `interaction_protocol.md`: Giao thức tương tác. Buộc Sub-agents phải xin ý kiến Tư lệnh khi thiếu dữ kiện, không được tự ý điền bừa. Trả lại quyền điều phối cho CEO khi kết thúc.
- `global_ielts_trigger.md`: Các trigger đặc biệt kích hoạt ngữ cảnh ôn thi IELTS.

---

## 5. Kiến trúc Bộ nhớ (Hybrid Memory Management)
Hệ thống lưu trữ bộ nhớ tại `agy-memory/` với triết lý Bottom-up và Anti-Amnesia:
- `SESSION_STATE.md`: Là nguồn sự thật tối thượng (Global Intent). Mọi thay đổi định hướng từ User đều phải được tóm tắt ngược lên đây.
- `changelog.md`: Nhật ký thay đổi.
- **Cơ chế chống mất trí nhớ (Anti-Amnesia):** Bắt buộc phải đọc lịch sử trước khi ghi đè thông tin.
- **Tích hợp dài hạn (Mem0):** Sử dụng `mem0ai` cục bộ với `infer=False`. Dùng chính Sub-Agent nội bộ để trích xuất *Facts*, đóng gói thành JSON (gồm `fact`, `category` (phân loại kép), `source_ref`, `action`) để lưu trữ chính xác, tránh phụ thuộc API ngoài.

---

## 6. Quy trình Tích hợp và Nguyên tắc Vận hành (The 6-Step Engine)

### 6.1. Quy trình 6 Bước Bắt buộc (Gated Workflow)
Mọi mệnh lệnh phức tạp từ Tư lệnh đều tự động bị chặn lại và ép phải đi qua 6 Bước:
1. **BƯỚC 1 - Elicitation & Specification:** Phỏng vấn làm rõ yêu cầu, tạo ra `workspace/Idea.md` (Static Spec) rồi xin duyệt (HITL).
2. **BƯỚC 2 - Action Breakdown:** Băm nhỏ công việc vào `ACTION_PLAN.md`. Quản lý chặt vòng đời 4 trạng thái (`TODO` -> `IMPLEMENTING` -> `NEEDS_REVIEW` -> `DONE`).
3. **BƯỚC 3 - Execution Delegation:** Giao việc cho "Makers" (Sĩ quan Công binh/Trinh sát) thực thi từng phần. **Tuyệt đối cấm báo DONE ở bước này**. Output chuyển ngay sang `NEEDS_REVIEW`.
4. **BƯỚC 4 - Testing & Evaluation:** Gọi "Reviewers" (Sĩ quan Kiểm sát) thẩm định sản phẩm độc lập.
5. **BƯỚC 5 - Proactive Feedback Loop:** Nếu Reviewer phát hiện lỗi hệ thống, kích hoạt cơ chế gỡ lỗi truy vết từ bản chất toán học. Nếu 100% Reviewers báo PASS -> Cập nhật task thành `DONE`.
6. **BƯỚC 6 - Synthesis:** Báo cáo kết thúc, dọn dẹp không gian và cập nhật `SESSION_STATE.md`.

### 6.2. 3 Quy tắc Hành xử Tối thượng (Core Operating Behaviors)
Theo thiết kế của kỹ năng `using-agent-skills`, toàn bộ hệ thống phải tuyệt đối tuân thủ 3 nguyên tắc thép:
1. **Hỏi trước khi Đoán (Ask Before Guessing):** Không bao giờ tự suy diễn các thông số hệ thống điện (Base MVA, độ sụt áp, v.v.) nếu Tư lệnh chưa cung cấp.
2. **Quyền lực tuyệt đối của Reviewers:** Bất kỳ Reviewer nào giơ cờ ĐỎ (Critical) ở Bước 4 liên quan đến sai bản chất Vật lý/Toán học, hệ thống phải **DỪNG LẠI và xin chỉ thị từ Tư lệnh (HITL)** ngay lập tức. Meta-Agent không được phép tự cho Maker sửa lỗi vòng lặp.
3. **Cập nhật Bộ nhớ Động (Memory Sync):** Tệp `Idea.md` sẽ bị "đóng băng" sau Bước 1. Mọi giới hạn hệ thống hay góc nhìn mới tìm ra trong quá trình sửa lỗi (Bước 5) bắt buộc phải dùng kỹ năng `manage-memory` để ghi chú ngược lên phần **Progress & Changelog** của `agy-memory/SESSION_STATE.md`.
