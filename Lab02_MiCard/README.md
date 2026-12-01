# Lab 2: MiCard

Danh thiếp số Flutter theo đề trang 2: ảnh đại diện minh họa, tên, nghề nghiệp và thông tin liên lạc; sử dụng Material, Card, ListTile, icon và Column.

## Chạy ứng dụng

```powershell
cd D:\HOC\HK7\DNT\LAB\Lab02_MiCard
.\flutter-local.ps1 pub get
.\flutter-local.ps1 run -d chrome
```

Đã thêm script gọi trực tiếp Flutter SDK để xử lý trường hợp `flutter.bat` bị treo trên máy.

## Học code

- `lib/main.dart`: `main()` khởi chạy app, `MaterialApp` đặt giao diện Material, `Scaffold` tạo màn hình.
- `MiCardPage` là StatelessWidget vì nội dung không đổi khi sử dụng. Thay các hằng số `name`, `role`, `email`, `phone` bằng thông tin của bạn.
- `Column` xếp ảnh và nội dung theo chiều dọc; `SingleChildScrollView` cho phép cuộn ở màn hình thấp.
- Avatar dùng icon minh họa, không cần thêm ảnh cá nhân hay tải ảnh ngoài. Có thể thay bằng `Image.asset` nếu muốn tự thêm ảnh.
- `_ContactCard` là widget dùng lại, dựng mỗi dòng liên lạc bằng `Card` và `ListTile`.
- Màu nền xanh đậm và điểm nhấn xanh bạc hà tạo tương phản với thẻ liên hệ sáng.

## Kiểm tra

Chạy `.\flutter-local.ps1 analyze` rồi `.\flutter-local.ps1 build web`. Quan sát tiêu đề, avatar, tên, chức vụ, điện thoại và email; thu nhỏ cửa sổ để kiểm tra có thể cuộn mà không tràn.

## Gợi ý video demo (bạn tự quay)

1. Giới thiệu đây là danh thiếp số MiCard.
2. Mở ứng dụng và chỉ avatar, tên, nghề nghiệp, điện thoại, email.
3. Mở `lib/main.dart`, giải thích `Column`, widget `_ContactCard`, `Card` và `ListTile`.
4. Mở `pubspec.yaml` để chỉ ra cấu trúc project và Material icons.

Thông tin trên app là dữ liệu mẫu; hãy đổi trước khi quay/nộp.

