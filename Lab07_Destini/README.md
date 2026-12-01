# Lab 7: Destini

Chọn hành động để đi đến những đoạn truyện khác nhau. Cuối truyện chỉ hiện nút Bắt đầu lại nhờ Visibility.

- `lib/story.dart`: class Story với hai lựa chọn và chỉ số đoạn kế tiếp.
- `lib/story_brain.dart`: dữ liệu và logic chuyển nhánh.
- `lib/app.dart`: StatefulWidget cập nhật câu chuyện bằng setState.
- Ảnh nền từ https://github.com/londonappbrewery/destini-challenge-starting/tree/master/images.

Demo tự quay: thử hai nhánh khác nhau, đi đến kết thúc, bắt đầu lại; giải thích Story, StoryBrain, Visibility.

## Chạy bằng VS Code / PowerShell

```powershell
cd D:\HOC\HK7\DNT\LAB\Lab07_Destini
.\flutter-local.ps1 pub get
.\flutter-local.ps1 run -d chrome
```

Video do bạn tự quay.

## Kiểm tra

```powershell
.\flutter-local.ps1 analyze
.\flutter-local.ps1 test
.\flutter-local.ps1 build web
```

