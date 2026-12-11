# thu_xin_phep — Thư xin phép bản quyền (CONTENT-013-THU-XIN-PHEP, THƯ-12)

Bản nháp thư xin phép cho **Thầy đọc, sửa và gửi**. Agent không gửi thư.

> **Trạng thái (2026-12-11):** 3 thư đã điền đủ người gửi (Pabhassara Citto — tên đời Phan Đình Thái, Thiền viện Na Uyana, Sri Lanka), ngày 11/12/2026 và địa chỉ trả lời `Pabhassaracitto@gmail.com` — Thầy xác nhận. Sẵn sàng để Thầy gửi; riêng thư Minh Châu vẫn cần xác minh đơn vị giữ quyền trước khi gửi.

Căn cứ: [`../KIEM_TRA_GIAY_PHEP_v1.md`](../KIEM_TRA_GIAY_PHEP_v1.md) mục 4 (việc 1–2),
D37 ([`../../DECISIONS_v2.1.md`](../../DECISIONS_v2.1.md)).

## 4 file

| File | Thư gửi ai | Ngôn ngữ |
|---|---|---|
| [`VRI_en.md`](VRI_en.md) | VRI — xin phép trích văn bản CST | Anh (**gửi bản này**) |
| [`VRI_vi.md`](VRI_vi.md) | — (bản dịch để Thầy đọc thư VRI) | Việt |
| [`BAN_DICH_MINH_CHAU_vi.md`](BAN_DICH_MINH_CHAU_vi.md) | Đơn vị giữ quyền bản dịch HT. Thích Minh Châu — xin phép dùng tên kinh + trích ngắn có ghi công | Việt |
| [`README.md`](README.md) | — (file này) | Việt |

## Gửi cho ai · kênh nào

1. **VRI (ưu tiên cao):** email `help@tipitaka.org`
   — nguồn: [README `VipassanaTech/tipitaka-xml`](https://github.com/VipassanaTech/tipitaka-xml#readme)
   và [issue #2152](https://github.com/VipassanaTech/tipitaka-xml/issues/2152) (đề xuất
   header *"… redistribution is not permitted without prior approval … contact
   help@tipitaka.org"*). Gửi [`VRI_en.md`](VRI_en.md).
2. **Bản dịch HT. Thích Minh Châu — ⚠️ cần xác minh đơn vị giữ quyền** (chưa có văn bản
   nào xác nhận chủ thể; xem mục 1 dòng "Bản dịch" trong `KIEM_TRA_GIAY_PHEP_v1.md`).
   Đầu mối công khai đã tra được (đều **cần xác minh** trước khi gửi):
   - Viện Nghiên cứu Phật học Việt Nam — Số 750 Nguyễn Kiệm, P. 4, Q. Phú Nhuận, TP.HCM ·
     `vncphvn@gmail.com` · nguồn: [vncphathoc.com](https://vncphathoc.com/co-cau-to-chuc/trung-tam/trung-tam-nghien-cuu-pg-viet-nam/),
     [thuvienphatgiao.com — Liên hệ](https://thuvienphatgiao.com/contact/lien-he.html)
     (địa chỉ 750 Nguyễn Kiệm trùng với Thư Viện Phật Giáo – Viện NCPH VN);
   - dự phòng: NXB Tôn Giáo (bản in 1991 — [trang sách trên thuvienphatgiao.com](https://www.thuvienphatgiao.com/buddhistbook/detail/book-1538/Kinh-Truong-Bo-tap-1.html))
     hoặc GHPGVN (Trung ương). **Không chắc thì ghi "cần xác minh", không đoán (D18).**
   Gửi [`BAN_DICH_MINH_CHAU_vi.md`](BAN_DICH_MINH_CHAU_vi.md). Căn cứ chủ thể quyền: bản in
   1991 của NXB Tôn Giáo, tái bản 2012 của Viện NCPH VN — xem
   [`KIEM_TRA_GIAY_PHEP_v1.md`](../KIEM_TRA_GIAY_PHEP_v1.md). Danh sách tên đính kèm lấy từ
   [`CONTENT-009-TEN-VIET-49.md`](../../review/ten_viet/CONTENT-009-TEN-VIET-49.md)
   (30 giữ / 18 đề xuất đổi / 1 chưa nguồn) — **HUB chưa chốt áp dụng bảng này**, nên thư
   không hứa đổi tên; chỉ đính kèm các tên đang dùng thực tế trong ứng dụng lúc gửi.

## Cần đính kèm khi gửi

- Danh sách trích dẫn: **154 đoạn Pali ngắn** (`fact_pali`; thường một đến vài câu/dòng kệ,
  121/154 đoạn có hơn một câu hoặc có lược "…") + **49 tên kinh** — đếm từ
  `assets/data/*.json` ngày 2026-12-11 (49 file Bit, 154 level, `index.json` không có
  level). Gợi ý đếm lại trước khi gửi:
  ```bash
  python3 -c "
  import json,glob
  f=[d for d in (json.load(open(p,encoding='utf-8')) for p in glob.glob('assets/data/*.json')) if 'intelligence_programs' in d]
  print('bits:',len(f),'| fact_pali:',sum(1 for d in f for l in d['intelligence_programs'] if l.get('fact_pali','').strip()),'| name:',sum(1 for d in f if d.get('name_pali')))"
  ```
- Dòng ghi công VRI trong thư là bản gọn (không đường dẫn repo); khi VRI trả lời, cập nhật
  `NOTICE` và màn "Nguồn & giấy phép" theo đúng câu VRI muốn.
- Mô tả app (đoạn mở đầu trong thư) + ảnh chụp màn hình mục **"Nguồn & giấy phép"** trong
  Cài đặt (việc `APP-004-NGUON-GIAY-PHEP`) và file `NOTICE`.
- Thư VRI gửi bằng **tiếng Anh** (`VRI_en.md`); `VRI_vi.md` chỉ để Thầy đọc.

## Lưu thư trả lời

Khi có thư trả lời (email hoặc bưu phẩm), Thầy (hoặc HUB) lưu vào
`docs/legal/thu_xin_phep/tra_loi/` kèm ngày nhận và người gửi, rồi cập nhật
`docs/legal/KIEM_TRA_GIAY_PHEP_v1.md` (mục 4) và `NOTICE` nếu điều kiện ghi công đổi.
Không sửa 4 file nháp ở trên sau khi đã gửi — nếu gửi bản khác, đổi tên thành
`*_v2.md` để giữ nguyên bản đã gửi.
