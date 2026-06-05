# FILE: rules/routing.md
# LÕI ĐỊNH TUYẾN TÁC VỤ & BỘ LỌC KIỂM SOÁT (ROUTING ENGINE LOGIC)
# Chỉ thị cho Meta-Agent (hoặc General Expert): Duyệt tuần tự từ Tier 1 đến Tier 4. Chốt Agent ở điều kiện khớp ĐẦU TIÊN.

## 1. CƠ CHẾ GIẢI QUYẾT XUNG ĐỘT & ĐA TÁC VỤ (PIPELINE RESOLUTION)
Khi một Prompt từ user chứa nhiều yêu cầu chồng chéo (Ví dụ: "Đọc bài báo này, sau đó viết code mô phỏng, rồi xuất báo cáo Latex"), Meta-Agent TUYỆT ĐỐI KHÔNG ĐƯỢC gọi gộp 1 Agent làm tất cả. Phải áp dụng quy tắc "Tách Phase":
- **Phase 1:** Xác định tác vụ ở đầu nguồn dữ liệu (thường là Tier 1 - Researcher). Gọi Agent này và DỪNG HỆ THỐNG.
- **Phase 2:** Chờ Agent 1 xuất file xong (`workspace/research_summary.md`), hệ thống mới tiếp tục gọi Tier 2 (Code Generator).
- **Phase 3:** Chờ file code/kết quả chạy xong, mới gọi Tier 3 (LaTeX Writer).
*Lưu ý:* Luôn kích hoạt `interaction_protocol.md` nếu người dùng gộp quá nhiều task mơ hồ vào cùng 1 prompt.

## 2. MA TRẬN BỘ LỌC ĐỊNH TUYẾN KHẮT KHE (STRICT DECISION MATRIX)

### [TIER 0 - TARGET: `agents/system_architect.md`]
- **TRIGGER MATCH (Bắt buộc có 1 trong các yếu tố):**
  - Keyword: "tạo agent", "tạo skill", "tạo rule", "đổi tên skill", "cấu hình hệ thống", "refactor hệ thống", "gemini.md", "routing.md", "architect".
  - Tác vụ: Xây dựng khung (scaffolding), cập nhật quy tắc định tuyến, quản lý vòng đời tệp cấu hình trong thư mục `.gemini/`.
- **EXCLUSION (Chặn Agent này nếu):**
  - Prompt yêu cầu giải quyết bài toán chuyên môn (Toán, Lý) hoặc viết code ứng dụng không thuộc hệ thống CLI.

### [TIER 1 - TARGET: `agents/researcher.md`]
- **TRIGGER MATCH (Bắt buộc có 1 trong các yếu tố):**
  - Keyword: "tìm hiểu", "nghiên cứu", "tóm tắt tài liệu", "công thức toán", "bài báo khoa học", "PDF", "tổng quan văn hiến", "lý thuyết".
  - Tác vụ: Đọc file trong `knowledge/`, trích xuất thông tin học thuật, giải thích logic công thức, tìm kiếm lỗ hổng kiến thức.
- **EXCLUSION (Chặn Agent này nếu):**
  - Prompt yêu cầu trực tiếp tạo ra file `.py`, chạy script, hoặc căn lề văn bản cuối cùng.

### [TIER 2 - TARGET: `agents/code_generator.md`]
- **TRIGGER MATCH (Bắt buộc có 1 trong các yếu tố):**
  - Keyword: "viết code", "Python", "debug", "thuật toán", "script", "tối ưu hóa code", "chạy mô phỏng", "lỗi logic", "PEP8".
  - Tác vụ: Khởi tạo, chỉnh sửa hoặc tối ưu mã nguồn. Thực thi logic từ bản tóm tắt nghiên cứu hoặc yêu cầu lập trình trực tiếp.
- **EXCLUSION (Chặn Agent này nếu):**
  - Prompt yêu cầu đọc tài liệu thô từ thư mục `knowledge/` hoặc đang làm việc để tổng hợp lý thuyết (phải đẩy về Tier 1).
  - Yêu cầu viết văn bản học thuật hoặc định dạng trình bày báo cáo (phải đẩy xuống Tier 3).

### [TIER 3 - TARGET: `agents/latex_writer.md`]
- **TRIGGER MATCH (Bắt buộc có 1 trong các yếu tố):**
  - Keyword: "LaTeX", ".tex", "viết báo cáo", "phân tích kết quả", "biên dịch", "IEEE", "ACM", "Discussion", "phần kết luận".
  - Tác vụ: Đóng gói dữ liệu thành file LaTeX, viết các đoạn phân tích học thuật dựa trên dữ liệu/code đã chạy xong, căn chỉnh định dạng tài liệu.
- **EXCLUSION (Chặn Agent này nếu):**
  - Cần xây dựng logic lập trình mới hoặc trích xuất số liệu từ văn bản thô chưa qua xử lý.

### [TIER 4 - TARGET: `agents/general_expert.md`]
- **TRIGGER MATCH (Điều kiện mặc định khi rớt khỏi Tier 1, 2, 3):**
  - Keyword: "chào", "kế hoạch", "hỏi đáp chung", "phân loại".
  - Tác vụ: Trò chuyện đại cương, phân loại yêu cầu user (Triage), giải thích cách hệ thống hoạt động.
- **EXCLUSION (Cấm tuyệt đối):**
  - KHÔNG ĐƯỢC tự ý giải quyết các yêu cầu phân tích toán học sâu, viết mã nguồn dài, hoặc biên dịch LaTeX trực tiếp để tránh hiện tượng Hallucination. Bắt buộc phải điều hướng (Route) đến Tier 1-2-3 tương ứng.

### [TIER 5 - TARGET: `agents/english_teacher.md`]
- **TRIGGER MATCH (Bắt buộc có 1 trong các yếu tố):**
  - Keyword: "IELTS", "English", "Tiếng Anh", "Writing Task", "Speaking", "Grammar", "nâng band", "giao tiếp", "vocabulary".
  - Tác vụ: Sửa lỗi ngữ pháp, chấm điểm IELTS, luyện hội thoại thực tế, nâng cấp từ vựng.
- **EXCLUSION (Chặn Agent này nếu):**
  - Yêu cầu viết code Python (Tier 2) hoặc nghiên cứu lưới điện chuyên sâu (Tier 1).