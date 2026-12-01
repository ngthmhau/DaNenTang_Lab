# Lab 4: Magic 8 Ball

Ứng dụng Magic 8 Ball theo đề lab 4: nhấn quả cầu hoặc nút để nhận một trong năm câu trả lời bằng hình ảnh.

## Chạy

```powershell
cd D:\HOC\HK7\DNT\LAB\Lab04_Magic8Ball
.\flutter-local.ps1 pub get
.\flutter-local.ps1 run -d chrome
```

## Đọc code

- `_answer` lưu chỉ số ảnh đang hiển thị.
- `Random.nextInt(5) + 1` chọn ngẫuiban số từ 1 đến 5.
- `setState` cập nhật trạng thái và làm Flutter dựng lại ảnh.
- `Image.asset` chọn ảnh `images/ball1.png` đến `ball5.png`, khai báo thư mục trong pubspec.yaml.
- Cả ảnh và nút đều gọi cùng `_askBall`; `StatefulWidget` phù hợp vì giao diện thay đổi sau tương tác.

## Gợi ý demo (bạn tự quay)

Giới thiệu quả cầu, nhấn vài lần để cho thấy câu trả lời thay đổi, sau đó giải thích `Random`, `setState`, `Image.asset` và phần assets trong pubspec.

