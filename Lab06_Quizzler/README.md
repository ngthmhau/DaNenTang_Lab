# Lab 6: Quizzler

Ứng dụng quiz Đúng/Sai gồm 7 câu hỏi. Mỗi lần chọn, app so sánh đáp án, thêm dấu kết quả và chuyển câu. Cuối vòng có thông báo tổng điểm; bấm BẮT ĐẦU LẠI để trở về câu đầu và xóa điểm cũ.

## Chạy trong terminal VS Code hoặc PowerShell

```powershell
cd D:\HOC\HK7\DNT\LAB\Lab06_Quizzler
.\flutter-local.ps1 pub get
.\flutter-local.ps1 run -d chrome
```

Script gọi trực tiếp SDK vì flutter.bat trên máy từng bị treo. Nhấn `r` để hot reload và `q` để dừng.

## Đọc code

- `lib/question.dart`: class Question chứa nội dung và đáp án bool.
- `lib/main.dart`: danh sách questions, chỉ số câu hiện tại và danh sách kết quả _scoreKeeper.
- `_answer`: so sánh đáp án, gọi setState để cập nhật giao diện và xử lý cuối vòng.
- `Wrap` hiển thị các dấu kết quả, tự xuống dòng khi thiếu chỗ.
- `SingleChildScrollView` giúp dùng được ở cửa sổ thấp hoặc khi xoay ngang.

## Demo do bạn tự quay

1. Giới thiệu quiz Đúng/Sai, bấm thử một đáp án sai để thấy dấu đỏ và một đáp án đúng để thấy dấu xanh.
2. Trả lời hết 7 câu, xem tổng điểm và bắt đầu lại để thấy điểm được xóa.
3. Giải thích Question, List, StatefulWidget và setState trong code.

## Kiểm tra

```powershell
.\flutter-local.ps1 analyze
.\flutter-local.ps1 test
.\flutter-local.ps1 build web
```
