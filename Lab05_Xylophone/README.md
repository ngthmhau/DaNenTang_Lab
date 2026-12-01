# Lab 5: Xylophone

Đàn xylophone bảy phím màu, mỗi phím phát một nốt.

## Chạy
```powershell
cd D:\HOC\HK7\DNT\LAB\Lab05_Xylophone
.\flutter-local.ps1 pub get
.\flutter-local.ps1 run -d chrome
```

## Tìm hiểu
- `pubspec.yaml` khai báo package `audioplayers` và thư mục âm thanh.
- `playNote(number)` phát tệp tương ứng bằng `AssetSource`.
- `List.generate` dựng bảy phím, `Expanded` chia đều chiều cao.
- Player được giải phóng sau khi phát xong.

## Demo (bạn tự quay)
Chạm từng phím để nghe nốt khác nhau; giải thích assets, package, hàm playNote nhận tham số và List.generate tạo giao diện lặp.

Âm thanh lấy từ repo [London App Brewery Xylophone](https://github.com/londonappbrewery/xylophone-flutter).

