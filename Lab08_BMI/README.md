# Lab 8: BMI Calculator

Chọn giới tính, chỉnh chiều cao 120–220 cm, tăng/giảm cân nặng và tuổi rồi CALCULATE. Màn kết quả hiện BMI, phân loại và lời khuyên; RE-CALCULATE quay lại dữ liệu đã nhập.

- `lib/calculator_brain.dart`: BMI = kg / (m × m), phân loại dưới 18.5, từ 18.5 đến dưới 25, từ 25 trở lên.
- `lib/components.dart`: ReusableCard, RoundIconButton, BottomButton.
- `lib/app.dart`: InputPage dùng setState và ResultsPage, điều hướng Navigator.push/pop.

Tuổi và giới tính phục vụ thực hành giao diện, không tham gia công thức. Phân loại là ví dụ cho BMI người lớn.

Demo tự quay: nhập chiều cao/cân nặng, tính, quay về thay đổi số rồi tính lại; giải thích công thức và Navigator.

## Chạy bằng VS Code / PowerShell

```powershell
cd D:\HOC\HK7\DNT\LAB\Lab08_BMI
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

