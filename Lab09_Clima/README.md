# Lab 9: Clima

Tìm thời tiết theo thành phố hoặc vị trí thiết bị bằng OpenWeatherMap Current Weather. Có trạng thái tải, thông báo lỗi mạng/API key/thành phố và biểu tượng theo điều kiện thời tiết.

## API key

Tạo tài khoản và lấy key tại https://home.openweathermap.org/api_keys (bạn tự thực hiện). Nhập key vào ô đầu của ứng dụng; app chỉ giữ key trong phiên hiện tại. Có thể truyền qua `--dart-define=OPENWEATHER_API_KEY=YOUR_KEY` khi chạy. Key chưa hợp lệ/chưa kích hoạt sẽ báo lỗi rõ ràng.

Chưa gọi API thật vì chưa có key của bạn. Kiểm tra tự động dùng phản hồi API giả lập, không phải dữ liệu thời tiết trực tiếp.

## Vị trí

Bấm VỊ TRÍ CỦA TÔI và cho phép truy cập khi thiết bị hỏi. Web cần localhost hoặc HTTPS. Nếu từ chối quyền, bạn vẫn có thể tìm theo thành phố. Android đã khai báo INTERNET và hai quyền vị trí; cần Android SDK để build/chạy Android.

## Code

- `location.dart`: kiểm tra dịch vụ vị trí và quyền GPS bằng geolocator.
- `networking.dart`: gọi HTTPS, timeout, kiểm tra HTTP status và giải mã JSON.
- `weather_model.dart`: dữ liệu thời tiết và biểu tượng.
- `app.dart`: nhập thành phố, key và xử lý trạng thái.

Demo tự quay: nhập key, tìm Hanoi,VN và một thành phố khác, dùng GPS, thử tên không tồn tại để hiện lỗi.

Tài liệu: https://openweathermap.org/current ; https://pub.dev/packages/geolocator ; https://pub.dev/packages/http

## Chạy bằng VS Code / PowerShell

```powershell
cd D:\HOC\HK7\DNT\LAB\Lab09_Clima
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

