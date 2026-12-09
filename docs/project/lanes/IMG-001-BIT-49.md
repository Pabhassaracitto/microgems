# IMG-001-BIT-49 — Ảnh cho 49 Bit (child-view, Spec §1.2 · task 0.4)

## Mục tiêu

Mỗi Bit có **một ảnh**. Ảnh hiện toàn màn hình ở chế độ Bé, cùng lúc với audio,
dùng chung cho thẻ tên (level 0) và các thẻ sự thật của Bit đó. Hiện chưa có ảnh
nào: app đang hiện chữ thay ảnh (`_NameFallback`).

## Hướng mỹ thuật (D35, HUB đã chốt; Thầy có thể đổi)

1. **Không vẽ hình Đức Phật dạng người** (mặt, thân). Dùng **biểu tượng** theo
   truyền thống mỹ thuật Phật giáo sơ kỳ: lá bồ-đề, cây bồ-đề, bánh xe Pháp, bảo
   tọa trống, dấu chân, bảo tháp, bình bát, y vàng gấp. Tôn giả và cư sĩ có thể
   xuất hiện **từ xa hoặc từ sau lưng**, không chân dung cận mặt.
2. **Không chữ trong ảnh**: không chữ Pali, không chữ Việt, không số. Tên đã hiện riêng.
3. Phong cách **thống nhất cả 49 ảnh**: minh họa phẳng, mềm, kiểu màu nước nhẹ.
   Nền sáng ấm (gần `AppTheme.backgroundWarm`). Một chủ thể rõ ở giữa, ít chi tiết,
   bé nhìn 1 giây là nắm được (tinh thần thẻ Doman). Không bạo lực, không cảnh sợ hãi.
   Ví dụ: Bit về "cửa ngõ bại vong" thì vẽ con đường rẽ hai nhánh, không vẽ người sa ngã.
4. Bố cục **vuông 1:1**, chủ thể nằm trong vùng an toàn 80% ở giữa. App hiển thị
   `BoxFit.contain` trên nền trắng.

**Cách giữ đồng bộ:** làm ảnh đầu tiên (Bit `sn2.4` Mangala) với
`generate_image offer_options=true` để Thầy chọn phong cách. Ảnh được chọn là
**ảnh mẫu phong cách**. 48 ảnh sau truyền ảnh mẫu vào tham số `images` và
`offer_options=false`. Mỗi ảnh mô tả theo nội dung Level 1 của Bit (đọc
`assets/data/<id>.json`).

## Kỹ thuật

- Quy ước file phẳng (giống D34): `assets/bits/<bit_id>.webp`, ví dụ
  `assets/bits/sn2.4.webp`. Thư mục `assets/bits/` đã có trong `pubspec.yaml`.
  Xoá file giữ chỗ `assets/bits/123.txt`.
- **Không sửa `assets/data/*.json`** (file của HUB). Trường `image` đang rỗng, nên
  thêm hàm `IntelligenceRenderer.imagePathFor(BitEntity bit)`: dùng `bit.imagePath`
  nếu khác rỗng, còn không thì dùng `assets/bits/<id>.webp`. Thay chỗ đang dùng
  `card.bit.imagePath` trong `session_provider.dart` (`currentHasImage`) và
  `child_card_view.dart`.
- Script `tool/image_kit.py`: chuẩn hóa ảnh nguồn PNG/JPG thành WebP 1024×1024,
  chất lượng khoảng 80, **≤ 200 KB/ảnh** (49 ảnh ≤ 10 MB). Lệnh `status` liệt kê Bit
  thiếu ảnh. Pillow cài trong venv (`python3 -m venv /tmp/iv && /tmp/iv/bin/pip
  install pillow`), vì pip hệ thống bị chặn.
- Ảnh nguồn gốc không commit. Chỉ commit WebP đã chuẩn hóa.
- Ghi nguồn ảnh vào `assets/bits/CREDITS.md`: "ảnh AI tạo trên Arena, ngày, prompt
  rút gọn". Mục 0.3 Legal cần thông tin này.
- Test: `imagePathFor` (có `image` thì dùng, rỗng thì dùng quy ước), cùng một test
  quét để mỗi file trong `assets/bits/` khớp với một Bit có thật.

## File được chạm

`assets/bits/**` · `tool/image_kit.py` · `lib/domain/content/intelligence_renderer.dart`
(chỉ thêm `imagePathFor`) · `lib/presentation/providers/session_provider.dart` (dòng
`currentHasImage`) · `lib/presentation/widgets/child_card_view.dart` · `test/**`.

## Nghiệm thu

1. Đủ 49 ảnh, cùng phong cách, đúng 4 điều hướng mỹ thuật ở trên. `image_kit.py
   status` báo 49/49.
2. Tổng `assets/bits/` ≤ 10 MB.
3. CI xanh. Bản web preview hiện ảnh ở chế độ Bé.
4. Chia PR: **PR 1** gồm code, script và 5 ảnh đầu (để HUB và Thầy duyệt phong
   cách). **PR 2** gồm 44 ảnh còn lại.
