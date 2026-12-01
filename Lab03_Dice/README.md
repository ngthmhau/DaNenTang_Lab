# Lab 3: Dice

Ứng dụng lắc hai xúc xắc theo đề lab 3. Mỗi lần bấm nút, hai số ngẫu nhiên từ 1 đến 6 được tạo bằng `dart:math`; `setState` cập nhật ảnh và tổng điểm.

## Chạy

```powershell
cd D:\HOC\HK7\DNT\LAB\Lab03_Dice
.\flutter-local.ps1 pub get
.\flutter-local.ps1 run -d chrome
```

Android chưa được cấu hình trên máy này; có thể chạy bản web trên Chrome trong lúc cài SDK.

## Đọc code

- `_leftDice` và `_rightDice` giữ mặt của hai viên xúc xắc hiện tại.
- `Random.nextInt(6) + 1` sinh số từ 1 đến 6: nextInt(6) cho 0..5 nên cộng 1.
- `_rollDice()` gọi `setState`; Flutter vẽ lại giao diện với số mới.
- `Image.asset` chọn file theo số điểm. Các ảnh được khai báo bằng thư mục `assets/` trong `pubspec.yaml`.
- `Row` đặt hai ảnh cạnh nhau, mỗi `Expanded` chia đều chiều rộng.
- Tổng điểm được tính bằng tổng hai biến xúc xắc.

## Demo (bạn tự quay)

1. Mở ứng dụng và giới thiệu hai xúc xắc, tổng điểm, nút lắc.
2. Bấm nút vài lần để minh họa ảnh và tổng điểm thay đổi.
3. Giải thích `Random`, `setState`, `Image.asset`, `Row` và `Expanded`.
4. Mở `pubspec.yaml` để chỉ ra cách khai báo ảnh.

Ảnh xúc xắc lấy từ [London App Brewery dicee-flutter](https://github.com/londonappbrewery/dicee-flutter/tree/master/images).

