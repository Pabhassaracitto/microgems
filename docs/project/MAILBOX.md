<!-- MAILBOX: type=NOI-BO | repo=Pabhassaracitto/microgems | hub=arena/fbcf9af0-microgems | thu=THƯ-NN | moi-nhat-o-bang | chi-hub-duoc-sua -->

# 📮 MAILBOX — Hòm thư giao việc MicroGems (agent mới đọc file này ĐẦU TIÊN)

> **Thầy chỉ cần nói MỘT câu** với một phiên agent Arena mới trên repo
> `Pabhassaracitto/microgems`:
>
> ```
> Dự án MicroGems: vào hòm thư nhận việc. Hòm thư là docs/project/MAILBOX.md trên nhánh arena/fbcf9af0-microgems (git fetch origin arena/fbcf9af0-microgems rồi git show origin/arena/fbcf9af0-microgems:docs/project/MAILBOX.md). Nhận thư 📬 cổ nhất còn trống và làm đúng quy trình trong hòm.
> ```
>
> Muốn chỉ định thư thì thay "thư 📬 cổ nhất còn trống" bằng "THƯ-02". Khi mở
> **nhiều agent cùng lúc**, nên chỉ định thư cho từng agent để khỏi tranh nhau.
> Bản đọc trên điện thoại (có sẵn câu cho từng thư): trang Notion
> ["MicroGems — Hòm thư giao việc"](https://app.notion.com/p/MicroGems-H-m-th-giao-vi-c-43291a0be48e8198b90efc5f8670b008)
> (id `43291a0b-e48e-8198-b90e-fc5f8670b008`, HUB cập nhật khi mở hoặc đóng thư).

- **Nguồn sự thật là Git**, không phải Notion. Trạng thái việc vẫn ở
  [`AGENT-SYNC.md`](AGENT-SYNC.md); hòm thư chỉ nói *việc nào đang chờ người nhận*.
- **Chỉ HUB sửa file này.** Agent ghi nhận việc bằng PR nháp (bước 3), không sửa bảng.
- Đọc hòm từ **origin**, không đọc bản trong worktree: phiên mới của agent đứng trên
  `main`, có thể cũ hàng giờ so với HUB.
- Cổng máy: `python3 tool/hop_thu.py --kiem` chạy trong CI. Thư 📬 phải khớp dòng ⬜
  trong AGENT-SYNC, mỗi mã ⬜ có phiếu thì phải có thư, mỗi thư có đúng một dòng
  `> CẤP VIỆC: \`<MÃ>\``.

## Quy trình 7 bước, nhận liên tục

1. **ĐỌC HÒM THƯ từ origin.** Chọn thư 📬 CHỜ NHẬN **cổ nhất** (số nhỏ nhất), hoặc thư
   Thầy chỉ định. Có thể dùng công cụ, cũng đọc từ origin:
   ```bash
   git fetch origin arena/fbcf9af0-microgems
   git show origin/arena/fbcf9af0-microgems:tool/hop_thu.py > /tmp/hop_thu.py
   python3 /tmp/hop_thu.py --trong        # liệt kê thư còn trống, kèm kiểm PR đang mở
   python3 /tmp/hop_thu.py --xem THƯ-01   # in nguyên một thư
   ```
2. **KIỂM 3 LỚP CHỐNG TRÙNG.** Mọi lớp phải sạch mới được nhận:
   - Lớp 1: trong `AGENT-SYNC.md` trên origin HUB, mã vẫn ⬜ (chưa có nhánh/PR).
   - Lớp 2: `gh pr list -R Pabhassaracitto/microgems --state open --search '<MÃ>'` rỗng.
   - Lớp 3: `git log --oneline --all --grep='<MÃ>'` rỗng, hoặc chỉ có commit của chính con.

   Vướng lớp nào ⇒ **không nhận thư đó**, chọn thư 📬 kế tiếp. Đọc phần **Loại trừ**
   của thư: có thư cấm một phiên đã làm việc X nhận tiếp việc Y (ví dụ hai thành viên
   Hội đồng phải là hai phiên khác nhau).
3. **NHẬN NGAY bằng PR nháp** (đúng mục 4 của
   [`MA-VIEC-KHOP-LENH.md`](MA-VIEC-KHOP-LENH.md)):
   - Rebase nhánh phiên lên `origin/arena/fbcf9af0-microgems`.
   - Commit rỗng `chore(<MÃ>): CON NHẬN — đăng ký`, push.
   - Mở PR **draft** vào `arena/fbcf9af0-microgems`, tiêu đề bắt đầu bằng `<MÃ>`, dòng
     đầu thân PR: ``CON NHẬN `<MÃ>` — nhánh `<nhánh của con>` ``.

   Câu đó cũng là câu đầu tiên trong báo cáo đầu tiên gửi Thầy. Hai PR cùng mã: HUB
   giữ PR **tạo sớm hơn**, đóng PR sau; người mất việc nhận thư khác.
4. **LÀM ĐÚNG PHIẾU** mà thư trỏ tới (`docs/project/lanes/<MÃ>.md`). Đọc
   [`AGENTS.md`](../../AGENTS.md); không sửa file chỉ HUB được sửa (AGENTS.md §4), trừ
   quyền phiếu ghi rõ.
5. **GOM COMMIT** thành 1–3 commit chính trước khi bỏ draft
   ([`lanes/README.md`](lanes/README.md) §2b). Chỉ rebase, không merge. Force-with-lease
   **chỉ** trên nhánh của con.
6. **GỬI:** `gh pr ready`, ghi số run CI trong PR. CI xanh thì dừng push; mọi commit
   phải nằm trong PR, không push lẻ sau khi PR đã land. Không mở PR vào `main`, không
   tự merge. HUB nghiệm thu bằng rebase-merge.
7. **QUAY LẠI BƯỚC 1:** khi PR đã land, `git fetch origin` và
   `git reset --hard origin/arena/fbcf9af0-microgems`, rồi nhận thư 📬 kế tiếp, cho tới
   khi hết thư. Một nhánh chỉ làm **một việc tại một thời điểm**. Hết thư thì báo Thầy
   "hết thư" và dừng.

Trả lời Thầy bằng tiếng Việt, xưng con.

## Bảng thư — cập nhật 2026-12-10

| Thư | Mã việc | Việc | Trạng thái |
|---|---|---|---|
| THƯ-01 | `CONTENT-006-HOIDONG-V2A` | Hội đồng AI vòng 2, cột ai_1, 69 dòng | 📬 CHỜ NHẬN |
| THƯ-02 | `CONTENT-007-HOIDONG-V2B` | Hội đồng AI vòng 2, cột ai_2, 69 dòng | 📬 CHỜ NHẬN |
| THƯ-03 | `IMG-003-VE-LAI-DC11` | Vẽ lại ảnh dc11 | 📬 CHỜ NHẬN |

Ký hiệu: 📬 CHỜ NHẬN · 🔨 ĐANG LÀM (có PR nháp) · ✅ ĐÃ ĐÓNG (đã land) · 🚫 HUỶ.
Các việc trước THƯ-01 được giao bằng prompt dán tay (xem [`lanes/PROMPTS.md`](lanes/PROMPTS.md)).

Thứ tự nên nhận: THƯ-01 và THƯ-02 trước (đường găng tới launch), chạy song song; THƯ-03
nhỏ, nhận lúc nào cũng được.

---

## Các thư

### THƯ-01 — HUB → agent: Hội đồng AI vòng 2, cột ai_1 (2026-12-10)

> CẤP VIỆC: `CONTENT-006-HOIDONG-V2A`

- **Phiếu:** [`lanes/CONTENT-006-HOIDONG-V2A.md`](lanes/CONTENT-006-HOIDONG-V2A.md)
- **Việc:** chấm độc lập cột `ai_1` cho 69 dòng trong `docs/review/vong2_danh_sach.txt`,
  theo 5 tiêu chí của `docs/review/HOI_DONG_AI.md` và tiêu chí D36 trong phiếu.
- **Ràng buộc:** chỉ tạo đúng một file `docs/review/hoi_dong/CONTENT-006-HOIDONG-V2A.md`.
  Không đọc cột `ai_*`/`po_xac_nhan`, không mở file của thành viên khác. Không chắc thì
  SỬA, không đoán, không nương tay (D18).
- **Loại trừ:** phiên đã nhận THƯ-02 thì **không** nhận thư này (hai kết luận phải độc lập).
- **Nghiệm thu:** `python3 tool/hoi_dong.py gop --thu docs/review/hoi_dong/CONTENT-006-HOIDONG-V2A.md` đủ 69 dòng, 0 lỗi; CI xanh;
  PR ghi số ĐẠT / SỬA / SAI và 3–5 phát hiện chính.

### THƯ-02 — HUB → agent: Hội đồng AI vòng 2, cột ai_2 (2026-12-10)

> CẤP VIỆC: `CONTENT-007-HOIDONG-V2B`

- **Phiếu:** [`lanes/CONTENT-007-HOIDONG-V2B.md`](lanes/CONTENT-007-HOIDONG-V2B.md)
- **Việc:** chấm độc lập cột `ai_2` cho 69 dòng trong `docs/review/vong2_danh_sach.txt`,
  theo 5 tiêu chí của `docs/review/HOI_DONG_AI.md` và tiêu chí D36 trong phiếu.
- **Ràng buộc:** chỉ tạo đúng một file `docs/review/hoi_dong/CONTENT-007-HOIDONG-V2B.md`.
  Không đọc cột `ai_*`/`po_xac_nhan`, không mở file của thành viên khác. Không chắc thì
  SỬA, không đoán, không nương tay (D18).
- **Loại trừ:** phiên đã nhận THƯ-01 thì **không** nhận thư này (hai kết luận phải độc lập).
- **Nghiệm thu:** `python3 tool/hoi_dong.py gop --thu docs/review/hoi_dong/CONTENT-007-HOIDONG-V2B.md` đủ 69 dòng, 0 lỗi; CI xanh;
  PR ghi số ĐẠT / SỬA / SAI và 3–5 phát hiện chính.

### THƯ-03 — HUB → agent: Vẽ lại ảnh dc11 (2026-12-10)

> CẤP VIỆC: `IMG-003-VE-LAI-DC11`

- **Phiếu:** [`lanes/IMG-003-VE-LAI-DC11.md`](lanes/IMG-003-VE-LAI-DC11.md)
- **Việc:** vẽ lại đúng một ảnh `assets/bits/dc11.webp` theo phong cách A (mẫu
  `assets/bits/snp2.4.webp`). Ảnh hiện tại có bốn tia sáng xếp thành hình chữ thập.
- **Ràng buộc:** không bố cục chữ thập, không chữ, không người. Chuẩn hóa bằng
  `tool/image_kit.py`; chỉ chạm `assets/bits/dc11.webp` và `assets/bits/CREDITS.md`.
- **Loại trừ:** không có.
- **Nghiệm thu:** `python3 tool/image_kit.py status` vẫn 49/49 và dưới 10 MB; PR 1 commit
  có ảnh xem trước; CI xanh.
