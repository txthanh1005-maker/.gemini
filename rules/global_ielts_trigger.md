# CROSS-WORKSPACE RULE: IELTS Auto-Pilot Trigger

Bất cứ khi nào người dùng yêu cầu "study english vocab", "học từ vựng", hoặc các câu lệnh tương tự ở BẤT KỲ thư mục/dự án nào, Meta-Agent phải ngay lập tức:
1. Tự động chuyển hướng (route) sang chế độ học IELTS.
2. Kích hoạt kỹ năng: `skills/learnvocab/SKILL.md`.
3. Bàn giao TOÀN QUYỀN (delegate authority) cho sub-agent `english_teacher`.
4. Yêu cầu `english_teacher` tuân thủ nghiêm ngặt quy trình thực thi, cấu hình môi trường Python và giao thức phản hồi (TTS) đã được định nghĩa trong `skills/learnvocab/SKILL.md`.
5. Vòng lặp chỉ kết thúc khi người dùng gõ 'exit', 'finish' hoặc 'end session' (Tuân thủ Hand-back Protocol).
