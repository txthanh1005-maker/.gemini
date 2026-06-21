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

## 3. Hệ thống Kỹ năng (Skills)
Skills là các công cụ mở rộng năng lực của Agents. Các Skill nổi bật bao gồm:

**Quy trình/Quản lý dự án:**
- `using-agent-skills`: "Bản đồ" chỉ dẫn luồng công việc 6 bước của hệ thống.
- `spec-driven-development`: Xây dựng Đặc tả sống (`Idea.md`).
- `planning-and-task-breakdown`: Chia nhỏ công việc thành `ACTION_PLAN.md`.
- `incremental-implementation`: Triển khai code từng bước nhỏ.
- `test-driven-development`: Code định hướng kiểm thử.
- `doubt-driven-development`: Đánh giá chéo, kiểm tra khắt khe trước khi chốt phương án.

**Lĩnh vực Chuyên môn:**
- `power-system-lit-review`: Quy trình 6-phase review các bài báo lĩnh vực Grid Stability/VSG.
- `learnvocab`: Chế độ Auto-Pilot hỗ trợ học từ vựng IELTS.

**Hỗ trợ Tương tác & Bộ nhớ:**
- `manage-memory`: Quản lý bộ nhớ ngắn/dài hạn, chống Amnesia (Mất trí nhớ).
- `interview-me`: Phỏng vấn User để làm rõ yêu cầu (tránh giả định sai).
- `idea-refine`: Làm sắc nét các ý tưởng còn thô sơ.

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

## 6. Quy trình Tích hợp và Vận hành (The 6-Step Engine)
Mọi mệnh lệnh phức tạp từ Tư lệnh đều tự động bị chặn lại và ép phải đi qua 6 Bước:

1. **Elicitation & Specification (Gom ý & Đặc tả):** Không đoán mò. Dùng `interview-me` nếu mơ hồ. Tạo ra `workspace/Idea.md` (Living Spec) rồi xin duyệt (HITL).
2. **Action Breakdown (Lên kế hoạch):** Băm nhỏ công việc vào `ACTION_PLAN.md`. Thiết lập vòng đời 4 trạng thái cho mỗi task: `TODO` -> `IMPLEMENTING` -> `NEEDS_REVIEW` -> `DONE`.
3. **Execution Delegation (Thực thi):** Gọi các "Makers" (Sĩ quan Công binh) tạo sản phẩm. **Tuyệt đối cấm báo DONE ở bước này**. Output chuyển sang `NEEDS_REVIEW`.
4. **Testing & Evaluation (Kiểm sát):** Gọi "Reviewers" thẩm định sản phẩm độc lập (chạy Test tự động hoặc đánh giá chéo).
5. **Proactive Feedback Loop (Phản hồi & HITL):** Nếu Reviewer báo Lỗi -> Báo cáo ngay cho Tư lệnh, không cho phép AI tự sửa vòng lặp (ngăn AI mắc kẹt). Nếu 100% Reviewers báo PASS -> Cập nhật thành `DONE`.
6. **Synthesis (Tổng kết):** Báo cáo kết thúc, dọn dẹp không gian, cập nhật `SESSION_STATE.md`.
