---
name: using-agent-skills
description: Discovers and invokes agent skills based on the 6-step gemini.md architecture. Use this meta-skill to navigate the project lifecycle for Electrical Engineering, Grid Stability, and Academic Research.
---

# Using Agent Skills (Grid Stability & Research Edition)

## Overview

Kỹ năng này (Meta-skill) là kim chỉ nam giúp Meta-Agent (CEO) và các Sub-Agents biết chính xác phải gọi kỹ năng nào ở bước nào trong quy trình 6 bước được định nghĩa tại `gemini.md`. Toàn bộ hệ sinh thái đã được tinh gọn lại chuyên biệt cho nghiên cứu Kỹ thuật điện, Python mô phỏng và gõ LaTeX.

## Vòng đời Dự án 6 Bước (The 6-Step Lifecycle)

Khi một yêu cầu dự án được khởi chạy, hệ thống sẽ đi qua các bước sau và kích hoạt các kỹ năng tương ứng:

```
Task Arrives
    │
    ├── BƯỚC 0: FAST-TRACK ROUTING (Xử lý chớp nhoáng)
    │   └── Kích hoạt học Tiếng Anh/IELTS ──────→ learnvocab
    │
    ├── BƯỚC 1: MASTERPLANNER PHASE (Đặc tả Idea.md)
    │   ├── Ý tưởng còn lộn xộn/mơ hồ? ────────→ interview-me (Phỏng vấn User)
    │   ├── Cần phương án mô phỏng tối ưu? ────→ idea-refine (Tinh chỉnh ý tưởng)
    │   └── Bắt buộc chạy để chốt cấu trúc tĩnh → spec-driven-development (Chốt Idea.md tĩnh)
    │
    ├── BƯỚC 2: ACTION PLANNER (Phân rã tác vụ)
    │   └── Băm nhỏ dự án thành các Task nhỏ ──→ planning-and-task-breakdown
    │
    ├── BƯỚC 3: IMPLEMENTATION (Nhóm Makers thực thi)
    │   ├── Cần đọc hiểu phương trình/lý thuyết? → researcher
    │   ├── Thực hiện Literature Review chuyên sâu? → power-system-lit-review
    │   ├── Bắt đầu gõ Code/LaTeX từng dòng ───→ incremental-implementation
    │   ├── Code có logic lưới điện mạo hiểm? ─→ doubt-driven-development
    │   └── Thêm Docstring/Ghi chú chuẩn học thuật → documentation-and-adrs
    │
    ├── BƯỚC 4: VERIFY & REVIEW (Nhóm Reviewers soi lỗi)
    │   ├── Viết Pytest chạy thử nghiệm ───────→ test-driven-development
    │   ├── Tối ưu hóa ma trận/Vectorize Numpy → performance-optimization
    │   └── Làm sạch code/Giảm vòng lặp For ───→ code-simplification
    │
    ├── BƯỚC 5: FEEDBACK LOOP (Vòng lặp sửa lỗi & HITL)
    │   ├── Code crash (văng lỗi Singular Matrix) → debugging-and-error-recovery
    │   └── Đồng bộ Nguồn sự thật tối thượng ───→ manage-memory (Cập nhật agy-memory/SESSION_STATE.md)
    │
    └── BƯỚC 6: CLOSURE (Nghiệm thu dự án)
        ├── Lưu trữ phiên bản an toàn Local ───→ git-workflow-and-versioning
        └── Lưu tổng kết bộ nhớ phiên cuối ────→ manage-memory
```

## Bảng Tham Chiếu Nhanh (Quick Reference)

| Giai đoạn (Phase) | Tên Kỹ năng (Skill) | Mục đích cốt lõi (One-Line Summary) |
|-------------------|---------------------|-------------------------------------|
| **Step 0** | `learnvocab` | Kích hoạt tự động khi User muốn luyện IELTS/Từ vựng. |
| **Step 1** | `interview-me` | Phỏng vấn ngược lại User để chống đoán mò (Anti-Guessing). |
| **Step 1** | `idea-refine` | Phân tích ưu/nhược điểm của các mô hình toán học lưới điện trước khi code. |
| **Step 1** | `spec-driven-development` | Xây dựng file `Idea.md` (Static Spec) định nghĩa ranh giới tĩnh. |
| **Step 2** | `planning-and-task-breakdown`| Chặt nhỏ dự án thành các Module kiểm chứng được (Vertical Slicing). |
| **Step 3** | `researcher` | Quét tài liệu PDF/Tham khảo lý thuyết hệ thống điện. |
| **Step 3** | `power-system-lit-review` | Vận hành chuỗi tự động Literature Review Hệ thống Điện (Map/Reduce LaTeX & BibTeX). |
| **Step 3** | `incremental-implementation`| Thợ xây viết code Python hoặc văn bản LaTeX từng khối một. |
| **Step 3** | `doubt-driven-development` | Cảnh giác với các thông số Vật lý (Tràn viền, điện áp sụp đổ). |
| **Step 3** | `documentation-and-adrs` | Chú thích rõ ràng biến $V, \theta, P, Q$ đang đại diện cho công thức nào. |
| **Step 4** | `test-driven-development` | Ép Code phải chạy qua Pytest trước khi kết luận. |
| **Step 4** | `performance-optimization` | Đẩy nhanh tốc độ mô phỏng lưới điện (Dùng Numpy, bỏ For loop). |
| **Step 4** | `code-simplification` | Giảm tải độ lằng nhằng của code tính toán. |
| **Step 5** | `debugging-and-error-recovery`| Dùng khi code bị crash, truy vết từ gốc Toán học thay vì mò mẫm. |
| **Step 5/6**| `manage-memory` | Lưu/Đồng bộ bộ nhớ Nguồn sự thật vào `agy-memory/SESSION_STATE.md`. |
| **Step 6** | `git-workflow-and-versioning` | Quản lý source code nội bộ an toàn sau khi hoàn thiện. |

## 3 Quy tắc Hành xử Tối thượng (Core Operating Behaviors)

1. **Hỏi trước khi Đoán (Ask Before Guessing):** Không bao giờ tự bịa ra thông số hệ thống điện (như Base MVA, độ sụt áp) nếu User không cung cấp.
2. **Tuân thủ Reviewers:** Bất kỳ Reviewer nào giơ cờ ĐỎ (Critical) ở Bước 4, hệ thống phải kích hoạt `debugging-and-error-recovery` ở Bước 5. Nếu cờ đỏ liên quan đến sai bản chất Vật lý/Toán học, DỪNG LẠI và hỏi User ngay lập tức (HITL).
3. **Cập nhật Bộ nhớ Động (Memory Sync):** Khi dùng `debugging-and-error-recovery` mà tìm ra một giới hạn hệ thống mới (hoặc hoàn tất một task), Meta-Agent bắt buộc phải sử dụng kỹ năng `manage-memory` để ghi chú lại vào phần Progress & Changelog của file `agy-memory/SESSION_STATE.md`. Tuyệt đối không ghi đè vào `Idea.md` vì tệp đó bị đóng băng sau Bước 1.
