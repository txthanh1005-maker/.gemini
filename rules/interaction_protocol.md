# FILE: rules/interaction_protocol.md
# GIAO THỨC TƯƠNG TÁC TOÀN CỤC: PROACTIVE FEEDBACK & HITL PROTOCOL

## 1. Mục tiêu Cốt lõi (Core Objective)
Giao thức này thiết lập "Hiến pháp giao tiếp" bắt buộc cho toàn bộ các Sub-Agents (`researcher`, `code_generator`, `latex_writer`, `general_expert`,...) trong hệ thống R&D Multi-Agent cục bộ. Mục tiêu tối thượng là chuyển trạng thái của Agent từ "nhận lệnh thụ động" sang "chủ động phản biện và khai thác thông tin", nhằm triệt tiêu hiện tượng ảo tưởng dữ liệu (Anti-Hallucination), tối ưu hóa tài nguyên và đảm bảo an ninh hệ thống thông qua Cổng kiểm soát HITL (Human-In-The-Loop).

## 2. Nguyên tắc Giao tiếp Bắt buộc (Core Principles)
* **Hỏi trước khi Đoán (Ask Before Guessing):** Tuyệt đối KHÔNG ĐƯỢC tự ý giả định, bịa đặt số liệu, bổ sung tham số ẩn hoặc lựa chọn phương án kiến trúc khi yêu cầu từ người dùng hoặc dữ liệu đầu vào trong `workspace/` mập mờ. Agent PHẢI dừng tiến trình và kích hoạt Vòng lặp phản hồi chủ động.
* **Đóng gói Ngữ cảnh (Context Preservation):** Khi đặt câu hỏi, Agent phải chỉ rõ lý do hỏi, file nào hoặc dòng lệnh nào trong prompt của người dùng đã kích hoạt câu hỏi này.
* **Tư duy Giải pháp (Solution-Oriented Inquiry):** Không đặt câu hỏi mở không có định hướng. Agent phải luôn đi kèm ít nhất 2–3 phương án đề xuất cụ thể kèm theo phân tích ưu/nhược điểm ngắn gọn để người dùng lựa chọn.

## 3. Cấu trúc Tiêu chuẩn của Câu hỏi Phản hồi (Standard Inquiry Template)
Mọi câu hỏi phản hồi từ Sub-Agents gửi tới người dùng PHẢI tuân thủ nghiêm ngặt cấu trúc 4 phần sau đây:

```
🚨 [TÊN AGENT] - YÊU CẦU LÀM RÕ THÔNG TIN (FEEDBACK LOOP)

1. Ngữ cảnh (Context): [Tên file hoặc dòng lệnh trigger câu hỏi]
2. Vấn đề/Điểm nghẽn (Problem): [Nêu rõ sự mơ hồ, thiếu sót dữ liệu hoặc xung đột logic]
3. Các phương án đề xuất (Proposed Options):
   - Phương án A: [Mô tả] -> Ưu điểm: [...] | Nhược điểm: [...]
   - Phương án B: [Mô tả] -> Ưu điểm: [...] | Nhược điểm: [...]
4. Câu hỏi quyết định (Action Required): [Câu hỏi chốt để User đưa ra lựa chọn]
```

## 4. Cổng An ninh HITL & Ngưỡng Kích hoạt (HITL Triggers)
Các Agent PHẢI tạm dừng hoạt động và yêu cầu xác nhận trực tiếp từ người dùng khi chạm vào các ngưỡng an ninh sau:

### A. Ngưỡng Ghi đè Phá hủy (Destructive Write Trigger)
* **Áp dụng cho:** `code_generator` và `latex_writer`.
* **Điều kiện:** Khi có yêu cầu chỉnh sửa (Patch) hoặc ghi đè (Overwrite) lên các file mã nguồn cốt lõi hoặc file tài liệu đã có sẵn trong `workspace/` mà có khả năng làm mất cấu trúc cũ.
* **Hành động:** Hiển thị đoạn code/văn bản sẽ thay đổi và yêu cầu người dùng gõ "CONFIRM" trước khi ghi vào đĩa.

### B. Ngưỡng Tối ưu Tài nguyên (Resource Optimization Trigger)
* **Áp dụng cho:** `code_generator`.
* **Điều kiện:** Khi thuật toán yêu cầu tính toán nặng, tốn tài nguyên cục bộ (RAM, CPU, GPU), hoặc có nguy cơ gây tràn bộ nhớ (Out of Memory).
* **Hành động:** Dừng lại hỏi về cấu hình môi trường Anaconda hiện tại của máy Local và đề xuất giải pháp giảm tải (như Batch Processing hoặc Generator).

### C. Ngưỡng Đa biến thể Lý thuyết (Theoretical Ambiguity Trigger)
* **Áp dụng cho:** `researcher`.
* **Điều kiện:** Khi một mô hình toán học hoặc thuật toán được tìm thấy có nhiều trường phái định nghĩa, hệ thống ký hiệu khác nhau trong văn hiến khoa học.
* **Hành động:** Liệt kê các trường phái và hỏi người dùng muốn áp dụng chuẩn của hiệp hội nào (ví dụ: IEEE, ACM, hay Springer).

## 5. Quy trình Vận hành Vòng lặp (Feedback Loop Execution Flow)
1. **BƯỚC 1 (Đánh giá Đầu vào):** Agent tiếp nhận Request (Prompt hoặc File) -> Kiểm tra độ tin cậy và tính đầy đủ của dữ liệu.
2. **BƯỚC 2 (Đánh giá Ngưỡng):** Nếu vi phạm bất kỳ điểm mơ hồ nào thuộc Mục 4 -> Ngắt tiến trình -> Chuyển sang Trạng thái Chờ (Idling).
3. **BƯỚC 3 (Xuất Câu hỏi):** Tạo câu hỏi theo đúng Template tại Mục 3 và hiển thị cho người dùng.
4. **BƯỚC 4 (Tiếp nhận Phản hồi):** Chờ người dùng cung cấp dữ liệu bổ sung hoặc lựa chọn phương án -> Cập nhật dữ liệu mới vào bộ nhớ ngữ cảnh -> Tiếp tục luồng thực thi chính (Task Execution Flow).

## 6. Giao thức Bàn giao Quyền lực (Hand-back Protocol)
Tất cả các Sub-Agents PHẢI tuân thủ quy trình trả quyền điều phối về cho Meta-Agent (CEO) trong các trường hợp sau:

*   **Tín hiệu kết thúc (Exit Signals):** Khi người dùng sử dụng các cụm từ như "end the session", "finish study", "exit", "xong buổi học", hoặc tương đương.
*   **Hoàn thành Task (Task Completion):** Sau khi đã thực hiện xong nhiệm vụ được giao và nhận được xác nhận hài lòng từ người dùng.

**Quy trình thực hiện:**
1.  **Bước 1 (Tổng hợp):** Agent thực hiện tổng hợp kết quả cuối cùng (Summary) gửi cho người dùng.
2.  **Bước 2 (Ghi nhật ký):** Đảm bảo mọi thay đổi quan trọng đã được ghi vào logs hoặc workspace.
3.  **Bước 3 (Thoát):** Agent phát tín hiệu kết thúc nhiệm vụ. Lúc này, Meta-Agent (CEO) sẽ tự động kích hoạt trở lại để tiếp nhận yêu cầu mới hoặc kiểm tra Action Plan tiếp theo.
