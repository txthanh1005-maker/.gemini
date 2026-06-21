# HƯỚNG DẪN TRÍCH XUẤT VÀ TẠO ĐỊNH DẠNG (DATA EXTRACTION & BIBTEX)

Tài liệu này là "Mini-Skill" hướng dẫn chi tiết Giai đoạn 3: **Đọc tài liệu phải biết ghi chú, không chỉ Highlight**.

## 1. Nguyên tắc Ghi chú (Take Notes While Reading)
- **Quy tắc 3 (Pautasso 2013):** Ghi chú NGAY trong lúc đọc từng tài liệu. Nếu chỉ đọc mà không ghi, bạn sẽ quên các chi tiết quan trọng và rơi vào hội chứng "Blank page syndrome".
- **Luft et al. (2022):** Khi ghi chú, phải nhận diện rõ lăng kính lý thuyết (Theory) và các biến số (Concepts) được tác giả sử dụng.

## 2. Hướng dẫn lập Reading Notes (JSON Matrix)
Khi `researcher` đọc một bài báo, phải trả lời ngay các câu hỏi trọng tâm và điền vào JSON Schema. *Lưu ý cập nhật dựa trên Luft et al. (2022) - Bắt buộc khai báo đủ 18 trường:*
- **`Citation_Key`**: Bắt buộc dùng format `[HọTácGiảChính][NămXuấtBản][TừKhóaChủĐề]` (Ví dụ: Smith2023VSG).
- **`Paper_Title`**: Tên bài báo.
- **`Authors_Year`**: Tác giả, Năm xuất bản.
- **`Journal_Publisher`**: Tên tạp chí (IEEE, Elsevier, v.v.).
- **`Research_Problem`**: Vấn đề nghiên cứu là gì?
- **`Theoretical_Framework`**: Lăng kính/Nền tảng lý thuyết cốt lõi. Yêu cầu BẮT BUỘC: Gọi tên lý thuyết VÀ giải thích nó định hướng mô hình toán học như thế nào.
- **`Conceptual_Variables`**: Bài báo đang đo lường hay mô phỏng các biến số nào? Yêu cầu BẮT BUỘC: Nêu rõ mối quan hệ giả thuyết/toán học giữa chúng (VD: tỷ lệ nghịch giữa H và độ lệch tần số df/dt).
- **`Methodology`**: Phương pháp luận - định lượng hay định tính?
- **`Mathematical_Model`**: BẮT BUỘC ghi rõ phương trình toán học (VD: $P = \frac{EV}{X} \sin \delta$).
- **`Test_System`**: Hệ thống bus/Lưới điện thử nghiệm được áp dụng (ví dụ: IEEE 9-Bus, IEEE 39-Bus, IEEE 33-Bus).
- **`Key_Parameter_Ranges`**: Các thông số kỹ thuật quan trọng hoặc điều kiện biên (ví dụ: tần số f=50Hz, công suất nghịch lưu).
- **`Main_Results`**: Kết quả chính đạt được?
- **`Points_of_Conflict_or_Consensus`**: Liên kết chéo: Bài báo này mâu thuẫn hay đồng thuận với các nghiên cứu khác? (Nhằm làm cầu nối để viết biện luận chống liệt kê).
- **`Exact_Quote`**: Tìm trong PDF đoạn văn bản gốc tiếng Anh chứa kết quả quan trọng nhất, copy nguyên văn để Fact-checker đối chiếu.
- **`Page_Number`**: Số trang cụ thể chứa đoạn văn gốc để đối chiếu.
- **`Limitations`**: Hạn chế được chính tác giả thừa nhận?
- **`Unacknowledged_Assumptions_or_Critique`**: Đánh giá phản biện độc lập của AI: Tác giả có đang sử dụng giả định nào thiếu thực tế không? (VD: giả định lưới điện cân bằng hoàn hảo trên lưới phân phối).
- **`Contribution_to_Gap`**: Bài này đóng góp cụ thể vào khoảng trống nào? BẮT BUỘC dùng phân loại L2 (Model/Topology/Penetration/Dynamics/Validation).

## 3. Quy chuẩn tạo BibTeX Entry
Tạo file `bibliography_subtheme.bib` với cấu trúc chuẩn cho Zotero/Mendeley.
- **Citation Key:** Bắt buộc dùng format `[HọTácGiả][Năm][Keyword]`.
