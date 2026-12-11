# APP-004-NGUON-GIAY-PHEP — Mục "Nguồn & giấy phép" trong app (D37)

## Vì sao

D37: MicroGems phi thương mại và **bắt buộc ghi nguồn**. Văn bản Pali CST của VRI chỉ được dùng
khi ghi công VRI; SuttaCentral, tên kinh theo bản dịch HT. Thích Minh Châu, font Noto (OFL) và
package Flutter cũng cần ghi công khi phân phối. Hiện app chưa có chỗ nào hiển thị nguồn gốc.

## Việc

1. Thêm một mục **"Nguồn & giấy phép"** (ListTile) ngay dưới công tắc "Hiện chú giải" ở cả hai
   chỗ Cài đặt trong `lib/presentation/screens/dashboard/dashboard_screen.dart` (dòng có
   `const ChuGiaiSwitch()`).
2. Bấm vào mở màn mới `lib/presentation/screens/about/nguon_giay_phep_screen.dart`, chữ to dễ
   đọc, tiếng Việt, gồm:
   - **Kinh văn Pali:** Chaṭṭha Saṅgāyana Tipiṭaka (CST) © Vipassana Research Institute,
     tipitaka.org, dùng cho mục đích học tập phi thương mại.
   - **Số hiệu kinh:** SuttaCentral (suttacentral.net), CC0.
   - **Tên kinh tiếng Việt:** theo bản dịch của HT. Thích Minh Châu; phần tiếng Việt trên thẻ là
     diễn ý của dự án.
   - **Ảnh và giọng đọc:** tạo bằng công cụ AI trên Arena.ai.
   - **Phông chữ:** Noto Sans, SIL Open Font License 1.1.
   - **MicroGems:** mã nguồn PolyForm Noncommercial 1.0.0; nội dung CC BY-NC-SA 4.0; địa chỉ
     github.com/Pabhassaracitto/microgems. Một câu: "Phi thương mại. Khi chia sẻ, xin ghi nguồn
     MicroGems."
   - Nút **"Giấy phép phần mềm"** gọi `showLicensePage` của Flutter (tự liệt kê giấy phép
     package). Đăng ký thêm giấy phép Noto OFL vào `LicenseRegistry` khi khởi động app (đọc
     `assets/fonts/NotoSans-OFL.txt`; nếu file chưa nằm trong `flutter.assets` của pubspec thì
     ghi yêu cầu vào PR, HUB thêm).
   Chữ lấy đúng theo file `NOTICE` ở gốc repo; không thêm khẳng định pháp lý mới.
3. Không mở link ra ngoài (app offline), chỉ hiển thị địa chỉ dạng chữ.
4. Test widget `test/presentation/nguon_giay_phep_test.dart`: mục hiện ở Cài đặt; bấm vào thấy
   đủ các dòng VRI, SuttaCentral, HT. Thích Minh Châu, Arena.ai, Noto, PolyForm, CC BY-NC-SA;
   nút "Giấy phép phần mềm" mở được LicensePage.

## File được chạm

`lib/presentation/screens/about/**`, `lib/presentation/screens/dashboard/dashboard_screen.dart`
(chỉ thêm ListTile), `lib/main.dart` (chỉ đăng ký LicenseRegistry), `test/**`. Không chạm
`assets/**`, `pubspec.*`, `web/**`.

## Nghiệm thu

Mục hiện ở cả hai chỗ Cài đặt; màn đủ 6 nhóm nguồn khớp `NOTICE`; test mới xanh; CI
`Web preview build` + `Android debug build` xanh. Không thêm tính năng nào khác (D21).
