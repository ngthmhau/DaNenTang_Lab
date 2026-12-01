# Lab 1: I Am Rich

Ứng dụng Flutter cơ bản theo trang 1 của `Labbaitap.pdf`: tiêu đề **I Am Rich**, thanh AppBar màu cam, ảnh kim cương xanh ở giữa, nền sáng. Có thêm biểu tượng kim cương Cupertino trên thanh tiêu đề để thực hành thư viện icon trong đề.

## 1. Mở và chạy project

Mở riêng thư mục `Lab01_IAmRich` bằng VS Code hoặc Android Studio. Trong PowerShell:

```powershell
cd D:\HOC\HK7\DNT\LAB\Lab01_IAmRich
flutter pub get
flutter run -d chrome
```

Máy hiện có Flutter 3.47.5 / Dart 3.13.4. Khi chuẩn bị bài, launcher `flutter.bat` bị treo nhưng Flutter tool trong SDK vẫn hoạt động. Nếu gặp tình trạng đó, nhấn Ctrl+C rồi dùng script đi kèm:

```powershell
.\flutter-local.ps1 pub get
.\flutter-local.ps1 run -d chrome
```

Script tìm SDK thông qua lệnh `flutter` trong PATH và gọi trực tiếp snapshot có sẵn; không thay đổi SDK. Trong terminal đang chạy app, nhấn `r` để hot reload, `R` để hot restart, `q` để dừng.

Để demo trên Android, bật máy ảo từ Android Studio hoặc cắm điện thoại đã bật USB debugging, chấp nhận kết nối trên điện thoại rồi chạy:

```powershell
.\flutter-local.ps1 devices
# Thay DEVICE_ID bằng ID Android vừa liệt kê.
.\flutter-local.ps1 run -d DEVICE_ID
```

## 2. Đọc code theo thứ tự

1. `pubspec.yaml`: tên project, phiên bản Dart, dependency `cupertino_icons` và đường dẫn ảnh ở mục `flutter/assets`. YAML cần thụt lề đúng.
2. `images/diamond.png`: ảnh được đóng gói cùng app, không tải từ Internet lúc chạy.
3. `lib/main.dart`: `main()` gọi `runApp()`, `MaterialApp` thiết lập ứng dụng, `Scaffold` chia màn hình thành thanh tiêu đề và nội dung.
4. `AppBar` hiển thị tiêu đề và `CupertinoIcons.suit_diamond`. `Center` đặt ảnh giữa màn hình; `Padding` tạo khoảng trống; `Image.asset` đọc ảnh đã khai báo.
5. Dùng `StatelessWidget` vì màn hình không có dữ liệu thay đổi. `BoxFit.contain` giữ tỉ lệ ảnh khi màn hình nhỏ hoặc xoay ngang.

Lab này sử dụng font mặc định; chưa cần tải font riêng. Android và web có sẵn trong project, mỗi lab tiếp theo sẽ nằm ở một thư mục độc lập cùng cấp.

## 3. Kiểm tra bài

Đã chạy `analyze` không có lỗi và `build web` thành công. Đã mở bản build trong Chrome, xác nhận tiêu đề, icon và ảnh hiện đúng. Chưa kiểm tra chạy trên Android vì chưa có thiết bị Android kết nối.

```powershell
.\flutter-local.ps1 analyze
.\flutter-local.ps1 build web
```

Khi mở app, kiểm tra: tiêu đề đúng, thanh màu cam, icon và ảnh kim cương hiện đầy đủ, không có màn hình lỗi đỏ hoặc nhãn DEBUG. Thu nhỏ cửa sổ hoặc xoay thiết bị để kiểm tra ảnh không tràn.

## 4. Gợi ý tự quay demo (khoảng 1 phút)

1. Giới thiệu “Lab 1 - I Am Rich, ứng dụng Flutter hiển thị ảnh và văn bản”.
2. Mở app trên Android hoặc trình duyệt, chỉ ra AppBar, tiêu đề và ảnh kim cương. Ưu tiên Android nếu giảng viên yêu cầu demo trên điện thoại.
3. Mở `images/` và phần khai báo `assets` trong `pubspec.yaml`.
4. Mở `lib/main.dart`, giải thích ngắn `MaterialApp`, `Scaffold`, `AppBar`, `Center`, `Image.asset` và `StatelessWidget`.
5. Có thể đổi màu AppBar rồi hot reload để minh họa, sau đó trả lại màu cam.

Video do bạn tự quay; project không chứa video hoặc thông tin sinh viên tự điền.

## Tài liệu và ảnh

- Đề: `D:\HOC\HK7\DNT\Labbaitap.pdf`, trang 1.
- [Hướng dẫn Flutter về assets](https://docs.flutter.dev/ui/assets/assets-and-images).
- [Nguồn ảnh kim cương mẫu](https://github.com/dimaodin/IAmRich/blob/master/images/diamond.png) từ project học tập IAmRich. Ảnh được lưu nguyên bản trong `images/diamond.png`.

