---
name: power-system-lit-review
description: Executes a 6-phase systematic literature review specifically tailored for Power Systems (Grid Stability, VSG, OPF). Includes modular synthesis, IEEE/ScienceDirect targeting, and Dual-Reviewer gates.
---

# 📖 SKILL DOCTRINE: HỆ THỐNG HÓA LITERATURE REVIEW HỆ THỐNG ĐIỆN (POWER SYSTEMS)

*Tài liệu đặc tả quy trình tác chiến Literature Review chuyên sâu cho các tác nhân AI. Quy trình này bắt buộc tuân thủ triết lý viết học thuật chuẩn quốc tế, xuất bản trực tiếp sang định dạng LaTeX (kèm file BibTeX .bib), xử lý song song, viết cắt nhỏ (Modular Synthesis), và thiết lập chốt chặn kiểm duyệt Kép nhiều cấp.*

---

## 1. PHẠM VI CHUYÊN MÔN & ĐỊNH HƯỚNG CHỦ ĐỀ (POWER SYSTEMS)
Tất cả các nghiên cứu phải bám sát các chủ đề cốt lõi của Hệ thống điện hiện đại:
- **Grid Stability:** Ổn định tần số (Frequency Stability), ổn định điện áp (Voltage Stability), ổn định góc rotor (Rotor Angle Stability) trong lưới điện có tỷ lệ nghịch lưu cao.
- **Renewable Integration:** Tích hợp nguồn năng lượng tái tạo (điện gió, điện mặt trời), ảnh hưởng của nguồn phân tán (DERs).
- **Virtual Synchronous Generators (VSG) / Grid-Forming (GFM):** Mô hình hóa máy phát đồng bộ ảo, bộ nghịch lưu tạo lưới (Grid-Forming Inverters) vs bám lưới (Grid-Following Inverters).
- **Optimal Power Flow (OPF):** Phân bố công suất tối ưu, tối ưu hóa lưới điện truyền tải và phân phối dưới các ràng buộc an toàn (SCOPF).

---

## 2. CHIẾN LƯỢC TÌM KIẾM HỌC THUẬT VÀ SỐ LƯỢNG TỐI ƯU
- **Nguồn tài liệu:** Chỉ tìm trên **IEEE Xplore** (ưu tiên IEEE Transactions) và **ScienceDirect** (Elsevier).
- **Khống chế số lượng:** **15 - 24 bài báo cho toàn dự án** (chia đều **5 - 8 bài báo** cho mỗi chủ đề nhỏ) nhằm bảo vệ context window của AI, tránh tóm tắt sơ sài và ảo giác.
- **Chiến lược tìm:** Ghi lại keyword đã dùng, thiết lập Boolean Query chính xác cho từng Sub-theme, xác định rõ tiêu chí loại trừ. Ưu tiên đọc các bài Review trước.

---

## 3. QUY TRÌNH TÁC CHIẾN SONG SONG & VIẾT CẮT NHỎ (MODULAR SYNTHESIS)

```mermaid
graph TD
    A[Chủ đề lớn của Tư lệnh] --> B[Giai đoạn 1: Scoping & Phân rã thành các Sub-themes]
    B --> C1[Sub-agent 1: Sub-theme 1]
    B --> C2[Sub-agent 2: Sub-theme 2]
    C1 --> D1[Giai đoạn 2 & 3: Lọc, Trích xuất Matrix 1 & Xuất BibTeX 1]
    C2 --> D2[Giai đoạn 2 & 3: Lọc, Trích xuất Matrix 2 & Xuất BibTeX 2]
    D1 --> E1[Giai đoạn 4A: Local Synthesis 1 - Viết LaTeX cục bộ]
    D2 --> E2[Giai đoạn 4A: Local Synthesis 2 - Viết LaTeX cục bộ]
    E1 --> F1[Local Dual-Review: Logical & Fact-Checker duyệt đoạn 1]
    E2 --> F2[Local Dual-Review: Logical & Fact-Checker duyệt đoạn 2]
    F1 & F2 --> G[Giai đoạn 4B: Global Integration - Meta-Agent ghép BibTeX & viết chuyển ý LaTeX]
    G --> H[Giai đoạn 5: Gap Identification - Quét khoảng trống toàn bài]
    H --> I[Giai đoạn 6: Global Review - Thẩm định chéo toàn bài]
    I -->|FAIL: Có lỗi trích dẫn/logic| J{Loại lỗi?}
    J -->|Lỗi Fact-Check/BibTeX| D1
    J -->|Lỗi Logic/Argumentation| E1
    I -->|PASS: Đạt tiêu chuẩn| K[DONE: Nghiệm thu hoàn thành]
```

### GIAI ĐOẠN 1: SCOPING & SUBJECT DECOMPOSITION (GIỚI HẠN & PHÂN RÃ CHỦ ĐỀ)
- **Process:** AI đánh giá độ rộng của chủ đề, thu hẹp và phân rã chủ đề lớn thành ít nhất 3 Sub-themes độc lập.

### GIAI ĐOẠN 2: SEARCH STRATEGY & QUALITY SCREENING (CHIẾC LƯỢC TÌM KIẾM & LỌC CHẤT LƯỢNG)
- **Process (Sub-agents):** Thiết kế Boolean Query riêng, lọc **5 - 8 bài báo xuất sắc nhất** thuộc tạp chí Q1/Q2 trên IEEE & ScienceDirect.
- 👉 **BẮT BUỘC ĐỌC (MINI-SKILL):** Tác nhân thực thi phải tham chiếu file `references/search_and_filter_process.md` để nắm rõ chiến lược tìm kiếm, quy tắc không ôm quá rộng và tiêu chí loại trừ.

### GIAI ĐOẠN 3: DATA EXTRACTION & BIBTEX GENERATION (TRÍCH XUẤT CHUYÊN SÂU & XUẤT BIBTEX)
- 👉 **BẮT BUỘC ĐỌC (MINI-SKILL):** Tác nhân thực thi phải tham chiếu file `references/data_extraction_schema.md` để áp dụng nguyên tắc ghi chú ngay lúc đọc (chống blank page syndrome).
- **Process (Sub-agents):** 
  1. Ghi chú Reading Notes ngay lập tức khi đọc từng tài liệu theo JSON Schema chuyên sâu. **Nghiêm cấm trích xuất định tính chung chung; bắt buộc ghi nhận mô hình toán học và lưới điện thử nghiệm.**
  2. **Quy chuẩn đặt tên Citation Key (chống xung đột khóa):** Bắt buộc sinh khóa trích dẫn theo định dạng: `[HọTácGiảChính][NămXuấtBản][TừKhóaChủĐề]` (không dấu, viết hoa chữ cái đầu).
     *Ví dụ:* Bài báo của John Smith năm 2023 về Virtual Synchronous Generator sẽ có key duy nhất là `Smith2023VSG`.
- **JSON Schema Trích xuất chuyên sâu:**
```json
{
  "Citation_Key": "Quy chuẩn: [HọTácGiảChính][NămXuấtBản][TừKhóaChủĐề] (Ví dụ: Smith2023VSG)",
  "Paper_Title": "[Tên bài báo]",
  "Authors_Year": "[Tác giả, Năm xuất bản]",
  "Journal_Publisher": "[Tên tạp chí - IEEE hay Elsevier?]",
  "Research_Problem": "[Vấn đề nghiên cứu cụ thể]",
  "Theoretical_Framework": "[Lăng kính lý thuyết: Gọi tên lý thuyết VÀ giải thích nó định hướng mô hình toán học như thế nào]",
  "Conceptual_Variables": "[Biến số khái niệm: Liệt kê VÀ nêu rõ mối quan hệ giả thuyết/toán học giữa chúng (VD: tỷ lệ nghịch giữa H và độ lệch tần số df/dt)]",
  "Methodology": "[Phương pháp luận định tính hay định lượng]",
  "Mathematical_Model": "Phương trình/Mô hình toán học cốt lõi sử dụng (dạng LaTeX, ví dụ swing equation, active/reactive power loop)",
  "Test_System": "Hệ thống bus/Lưới điện thử nghiệm được áp dụng (ví dụ: IEEE 9-Bus, IEEE 39-Bus, IEEE 33-Bus)",
  "Key_Parameter_Ranges": "Các thông số kỹ thuật quan trọng hoặc điều kiện biên (ví dụ: tần số f=50Hz, công suất nghịch lưu)",
  "Main_Results": "[Kết quả chính đạt được]",
  "Points_of_Conflict_or_Consensus": "[Liên kết chéo: Mâu thuẫn hay đồng thuận với các bài báo khác?]",
  "Exact_Quote": "[Đoạn văn gốc chứa kết quả/phương pháp luận được copy trực tiếp từ PDF]",
  "Page_Number": "[Số trang cụ thể chứa đoạn văn gốc để đối chiếu]",
  "Limitations": "[Hạn chế được chính tác giả thừa nhận]",
  "Unacknowledged_Assumptions_or_Critique": "[Đánh giá phản biện độc lập: Có giả định nào thiếu thực tế không?]",
  "Contribution_to_Gap": "[Đóng góp vào khoảng trống theo đúng phân loại L2: Model/Topology/Penetration/Dynamics/Validation]"
}
```

### GIAI ĐOẠN 4: SYNTHESIS & ARGUMENTATION (VIẾT BIỆN LUẬN HAI CẤP ĐỘ)

#### Giai đoạn 4A: Local Synthesis (Viết biện luận cục bộ - Sub-agents)
- 👉 **BẮT BUỘC ĐỌC (MINI-SKILL):** Tác nhân thực thi phải tham chiếu file `references/latex_synthesis_guide.md` để tuân thủ nguyên tắc "Chống kể chuyện", phân biệt bộ 3 Framework và đi tới Research Gap.
- **Process:** Viết đoạn tổng hợp lập luận cục bộ bằng định dạng hỗ trợ LaTeX. Gom nhóm các quan điểm đồng thuận/tranh luận, giải thích mâu thuẫn kỹ thuật (Conflict Deconstruction - ví dụ: so sánh hiệu quả trên lưới truyền tải vs lưới phân phối). Sử dụng lệnh trích dẫn `\cite{Citation_Key}` chuẩn xác. Đảm bảo tính ăn khớp của bộ ba học thuật (LR, TF, CF).

#### Giai đoạn 4B: Global Integration & BibTeX Merge (Tổng hợp toàn cục - Meta-Agent & Editor)
- **Process:** Ghép các đoạn Local Synthesis, viết các phần chuyển ý (Transitions) bằng định dạng LaTeX. Tiến hành gộp và làm sạch toàn bộ các BibTeX entry cục bộ thành file trích dẫn tổng thể duy nhất tại `references.bib`.

### GIAI ĐOẠN 5: GAP IDENTIFICATION & RANKING (XÁC ĐỊNH & PHÂN CẤP KHOẢNG TRỐNG)
- **Process:** Quét bản thảo và phân loại Research Gap theo 5 hệ quy chiếu chuyên biệt của Hệ thống điện, đồng thời xếp hạng theo 2 cấp độ ưu tiên:
  - **Cấp độ L1 (Sơ cấp):** Context_Gap, Audience_Gap.
  - **Cấp độ L2 (Trọng tâm - Bắt buộc phải có để làm đòn bẩy logic cho đề tài):**
    *   *Mô hình toán & Thuật toán (Mathematical Model & Algorithm):* Các cải tiến về phương trình điều khiển, tối ưu hóa.
    *   *Cấu trúc & Cấp độ lưới (Grid Topology & Scale):* So sánh lưới truyền tải vs lưới phân phối hoặc Microgrid.
    *   *Mức độ tích hợp điện tử công suất (Inverter Penetration Level):* Thách thức khi lưới chuyển dịch sang tỷ lệ nghịch lưu cao.
    *   *Động lực học & Thời gian đáp ứng (Dynamic Response & Timeframes):* Transient stability vs Steady-state.
    *   *Tính thực tiễn & Kiểm chứng (Experimental Validation):* Mô phỏng phần mềm vs Hardware-in-the-loop (HIL).

### GIAI ĐOẠN 6: GLOBAL DUAL-REVIEW & FEEDBACK LOOP (TỔNG DUYỆT & VÒNG PHẢN HỒI LỖI)
- **Process:** Kiểm tra sự trùng khớp trích dẫn và gọi đồng thời cả Logical Reviewer và Fact-Checker tiến hành tổng duyệt toàn văn.
- **Quy trình xử lý phản hồi khi kiểm duyệt bị FAIL (Feedback Loop Path):**
  *   *Nếu lỗi Fact-Check (Sai trích dẫn, sai số liệu, lỗi cú pháp BibTeX):* Trả hồ sơ lỗi về **Giai đoạn 3**.
  *   *Nếu lỗi Logical (Biện luận kể chuyện, thiếu liên kết lý thuyết, thiếu Gap L2):* Trả hồ sơ về **Giai đoạn 4A/4B**.

---

## 4. CƠ CHẾ KIỂM DUYỆT KÉP (DUAL-REVIEWER PROTOCOL)

### 1. SĨ QUAN BIỆN LUẬN (Logical & Academic Reviewer) - Ánh xạ hệ thống: `domain_reviewer`
*   **Tiêu chí đánh giá cứng:** Chống kể chuyện; kiểm tra tính ăn khớp của bộ ba học thuật (LR, TF, CF); đánh giá sự cần thiết của đề tài qua ít nhất một Gap L2.

### 2. SĨ QUAN ĐỐI SOÁT (Fact-Checker / Source Verification & BibTeX Auditor) - Ánh xạ hệ thống: `test-engineer`
*   **Tiêu chí đánh giá cứng:**
    1.  Đối soát 100% các câu tuyên bố kết quả trong bản thảo với trường `Exact_Quote` gốc.
    2.  Xác minh các bài viết có thật trên IEEE/ScienceDirect.
    3.  **Auditing BibTeX:** Kiểm tra tính hợp lệ cú pháp của file `references.bib` (tránh các lỗi biên dịch LaTeX).

---

## 5. AUTO-EXECUTION PROTOCOL (CƠ CHẾ THỰC THI CHUỖI TỰ ĐỘNG TOÀN CỤC)
Để đảm bảo quy trình chạy tự động (nhưng VẪN TUÂN THỦ HITL) khi Tư lệnh gọi skill này, Meta-Agent BẮT BUỘC tuân thủ chuỗi thực thi sau:

1. **Khởi tạo An toàn:** Khi nhận lệnh bắt đầu, Meta-Agent tự động tạo `Idea_Lit.md` và `ACTION_PLAN_Lit.md`. Việc dùng đuôi `_Lit` là để cách ly an toàn khỏi các file tổng của dự án. Cấu trúc của hai file này TƯƠNG ĐỒNG với file gốc nhưng chỉ giới hạn phạm vi tác vụ.
2. **Auto-Routing (Chaining Từng Giai Đoạn Bắt Buộc):** 
   - **Phase 1, 2 & 3:** Gọi `researcher` (Lọc bài báo VÀ Trích xuất JSON).
   - **Phase 4A:** Gọi `latex_writer` (Viết Local Synthesis).
   - **Local Review (F1 & F2):** Ngay sau Phase 4A, xuất JSON `call_agent_parallel` gọi `domain_reviewer` và `test-engineer` để duyệt bản draft cục bộ (Chống kể chuyện & Đối soát trích dẫn).
   - **Phase 4B & 5:** Meta-Agent trực tiếp gộp LaTeX, gộp BibTeX, và quét Gap tổng.
   - **Phase 6 (Global Review):** Xuất JSON `call_agent_parallel` gọi lại `domain_reviewer` và `test-engineer` để duyệt Final Report.
3. **Luật HITL Bắt Buộc (Step 5 Global Rule):** BẤT KỲ LỖI NÀO được phát hiện bởi Reviewers (như ảo giác trích dẫn, lỗi logic), Meta-Agent NGHIÊM CẤM TỰ ĐỘNG GỌI LẠI MAKER (researcher/latex_writer). Meta-Agent BẮT BUỘC PHẢI DỪNG HỆ THỐNG và in ra báo cáo lỗi cho Tư lệnh duyệt. Chỉ khi Tư lệnh đồng ý, mới được phép giao lại task.
4. **Báo cáo Cuối (Final Delivery):** Xuất thư mục hoàn chỉnh chứa `report.tex`, `references.bib` và `reading_notes.json`.
