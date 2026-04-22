# Máy Tính Nâng Cao - Flutter Advanced Calculator

## Thông Tin Sinh Viên

- **Họ tên:** Hồ Diên Đức
- **MSSV:** 2224802010941
---

## Mô Tả Dự Án

Ứng dụng máy tính đa năng mạnh mẽ được xây dựng bằng Flutter, hỗ trợ toàn diện các nhu cầu tính toán từ đời thường, học thuật khoa học đến lập trình hệ thống.

---

## Tính Năng Chính


### Chế Độ Máy Tính

1. Các Chế Độ Tính Toán
Chế Độ Cơ Bản: Hỗ trợ đầy đủ +, -, ×, ÷, %, dấu ngoặc và đổi dấu.
Chế Độ Khoa Học: Tích hợp các hàm lượng giác (sin, cos, tan), Logarit (log, ln), căn bậc hai, lũy thừa, giai thừa và các hằng số toán học ($\pi$, $e$).
Chế Độ Lập Trình Viên: * Chuyển đổi tức thời giữa 4 hệ cơ số: HEX, DEC, OCT, BIN.Thực hiện các phép toán Bitwise chuyên sâu: AND, OR, XOR, NOT, dịch bit.

### Tính Năng Nâng Cao

Quản lý Lịch sử: Lưu trữ 50 phép tính gần nhất, hỗ trợ xem lại và xóa linh hoạt.

Tùy biến Giao diện: Hỗ trợ Dark/Light mode với bảng màu hiện đại, tối ưu cho mắt.

Cấu hình linh hoạt: Thay đổi độ chính xác thập phân (2-10 chữ số) và đơn vị góc (DEG/RAD).

Xử lý an toàn: Chặn các lỗi toán học như chia cho 0, căn bậc hai số âm với thông báo thân thiện.
---

## Cấu Trúc Dự Án

```
lib/
├── main.dart                     # Entry point, cấu hình Provider
├── models/
│   ├── calculator_mode.dart     # Enum chế độ máy tính
│   ├── calculator_settings.dart  # Cấu hình người dùng
│   └── calculation_history.dart # Bản ghi lịch sử
├── providers/
│   ├── calculator_provider.dart  # Logic tính toán, state management
│   ├── history_provider.dart     # Quản lý lịch sử tính toán
│   └── theme_provider.dart       # Quản lý giao diện (Dark/Light)
├── screens/
│   ├── calculator_screen.dart    # Màn hình chính
│   ├── history_screen.dart       # Màn hình lịch sử
│   └── settings_screen.dart      # Màn hình cấu hình
├── services/
│   └── storage_service.dart      # Lưu trữ SharedPreferences
├── utils/
│   ├── calculator_logic.dart     # Các hàm tính toán cơ bản
│   ├── constants.dart            # Hằng số: màu sắc, font, kích thước
│   └── expression_parser.dart    # Xử lý biểu thức toán học
└── widgets/
    ├── button_grid.dart          # Lưới nút bấm
    ├── calculator_button.dart    # Nút bấm đơn lẻ
    ├── display_area.dart         # Khung hiển thị kết quả
    └── mode_selector.dart        # Bộ chọn chế độ
```

---

## Bảng Màu Thiết Kế

| Thuộc tính   | Light Theme | Dark Theme |
|--------------|-------------|------------|
| Background   | #F5F5F5     | #0D0D0D    |
| Surface      | #FFFFFF     | #1E1E1E    |
| Accent       | #FF6B6B     | #4ECDC4    |
| Text         | #1E1E1E     | #FFFFFF    |



