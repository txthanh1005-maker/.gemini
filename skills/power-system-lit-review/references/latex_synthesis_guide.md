# HƯỚNG DẪN TỔNG HỢP VÀ VIẾT LATEX (LATEX SYNTHESIS GUIDE)

Tài liệu này là "Mini-Skill" hướng dẫn chi tiết Giai đoạn 4, kết hợp triết lý của Pautasso (2013) và Luft et al. (2022).

## 1. Nguyên tắc "Không kể chuyện" & Tính Phản biện (Be Critical)
- **Quy tắc 6 (Pautasso):** Literature Review KHÔNG PHẢI là "sưu tầm tài liệu". Bạn phải có tính phản biện. Không chỉ đồng ý với các tác giả, mà phải tìm ra các giả định bị lỗi, phương pháp luận chưa chặt chẽ, hoặc sự mâu thuẫn giữa các nghiên cứu.
- **LỖI CHÍNH MẠNG:** Chỉ tổng quan kiểu *"Tác giả A nói gì, tác giả B phát hiện gì..."*.
- **Cấu trúc Logic (Quy tắc 7 Pautasso):** Bố cục bài viết theo chủ đề (Thematic), tuyệt đối không liệt kê theo trình tự thời gian (Chronological).

## 2. Phân biệt Bộ 3 Khung lý thuyết (Luft et al., 2022)
Luft et al. nhấn mạnh việc không được nhầm lẫn vai trò của 3 bộ phận này:
- **Literature Review (Tổng quan tài liệu):** Tổng hợp những gì đã biết, những gì chưa biết. **Mục đích:** Chỉ ra Khoảng trống (Gap) và chứng minh sự cần thiết của câu hỏi nghiên cứu.
- **Theoretical Framework (Khung lý thuyết):** Lăng kính lý thuyết chi phối toàn bộ bài viết. **Mục đích:** Định hướng việc chọn Phương pháp luận (Methodology).
- **Conceptual Framework (Khung khái niệm):** Vẽ bản đồ các biến số/khái niệm sẽ được đo lường. **Mục đích:** Trực quan hóa các mối quan hệ sẽ được kiểm chứng trong bài.

## 3. Literature Review BẮT BUỘC DẪN ĐẾN RESEARCH GAP
Phân loại Gap cần hướng tới:
- **L1 (Gap về bối cảnh/đối tượng):** Bối cảnh vận hành hoặc lưới điện chưa được khảo sát (VD: Lưới điện đảo xa).
- **L2 (Gap cốt lõi - Trọng tâm):** 
  - *Gap về lý thuyết:* Các nghiên cứu trước sử dụng lăng kính lý thuyết chưa phù hợp.
  - *Gap về phương pháp:* Phương pháp mô phỏng/thực nghiệm có độ trễ lớn.
  - *Gap về biến số:* Mối quan hệ động lực học giữa các biến số mới (Conceptual Variables) chưa được thiết lập phương trình.

## 4. Định dạng LaTeX Bắt buộc
- Mỗi đoạn Local Synthesis phải có: Câu chủ đề (Topic Sentence) -> Dẫn chứng có phản biện/so sánh (Critical comparison) -> Dẫn đến Gap.
- Bắt buộc dùng `\cite{...}` cho mọi trích dẫn.
- Sử dụng môi trường toán học `$...$` hoặc `\begin{equation}` nếu nhắc đến công thức.
