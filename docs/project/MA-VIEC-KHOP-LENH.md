# Giao thức "KHỚP LỆNH": mã việc và xưng danh

> Kế thừa từ In4Up (`docs/project/MA-VIEC-KHOP-LENH.md`), rút gọn cho MicroGems.
> Mục đích: (1) Thầy không phải nhớ chuỗi hex của nhánh; (2) agent mới tra một
> lệnh là biết việc của mình đã có ai làm chưa; (3) HUB biết đóng đúng PR/nhánh.

## 1. Mã việc

Định dạng `<VÙNG>-<SỐ>-<VIỆC>`: viết HOA, nối bằng gạch, không dấu cách, không dấu tiếng Việt.

- `<VÙNG>` gồm 3–6 ký tự. Hiện dùng: `HUB`, `AUDIO`, `IMG`, `TEST`, `WEB`, `CONTENT`, `APP`.
- `<SỐ>` là số thứ tự trong vùng, 3 chữ số: `001`, `002`…
- `<VIỆC>` gồm 2–3 từ nói đúng việc, ví dụ `BIT-49`, `ANDROID-CI`, `OFFLINE-SIZE`.

**Mã việc phải giống hệt nhau từng ký tự ở 4 chỗ:**

1. **Tiêu đề prompt** Thầy gửi agent, và tên file phiếu `docs/project/lanes/<MÃ>.md`.
2. **Subject commit đầu tiên** của nhánh: `chore(IMG-001-BIT-49): CON NHẬN — đăng ký`.
3. **Tiêu đề PR**: `IMG-001-BIT-49 — Ảnh 49 Bit`.
4. **Cột 1 "Mã việc"** trong [`AGENT-SYNC.md`](AGENT-SYNC.md).

## 2. Bước 0: XƯNG DANH (bắt buộc, làm trước mọi việc khác)

Câu **đầu tiên** trong báo cáo đầu tiên agent gửi Thầy phải đúng mẫu, nguyên văn:

> **CON NHẬN `<MÃ VIỆC>` — nhánh `arena/<sha>-microgems`**

Tên nhánh lấy bằng `git branch --show-current`. Các báo cáo sau chỉ cần mở đầu
bằng `<MÃ VIỆC>`.

**Lý do:** Thầy không nhớ được `arena/ab12cd34-microgems` ứng với prompt nào.
Thiếu câu này thì sau khi nghiệm thu không biết đóng nhánh nào.

## 3. Bước 1: tra sổ (trước khi viết dòng code nào)

```bash
MA='IMG-001-BIT-49'
git fetch origin arena/fbcf9af0-microgems
git show origin/arena/fbcf9af0-microgems:docs/project/AGENT-SYNC.md | grep "$MA"
git log --oneline --all --grep="$MA" | head -5
gh pr list -R Pabhassaracitto/microgems --state all --search "$MA in:title"
```

| Tra ra | Nghĩa | Làm gì |
|---|---|---|
| Dòng `⬜ chưa giao`, chưa có PR nào mang mã | Việc còn trống | **Nhận**, sang bước 2 |
| `🟡` / `⏳` / `🔵` / `🚫`, hoặc đã có PR **mở** mang mã | **Đã có người làm** | **KHÔNG nhận.** Báo Thầy: "đã có nhánh … giữ việc này" |
| `✅` / `🚀` | Đã xong | **KHÔNG làm lại.** Chỉ nhận phần "Chặn bởi" còn treo, nếu Thầy giao |
| `😴` | Người trước bỏ ngang | Được nhận lại. Ghi `⚠️ nhận lại từ <nhánh>` trong PR |
| Không có dòng nào | Mã chưa được HUB mở | Hỏi Thầy/HUB, **không tự đặt mã** |

## 4. Bước 2: đăng ký ngay bằng PR nháp

```bash
git commit --allow-empty -m "chore($MA): CON NHẬN — đăng ký"
git push -u origin HEAD
gh pr create --draft --base arena/fbcf9af0-microgems --title "$MA — <tên việc>" --body "CON NHẬN $MA — nhánh $(git branch --show-current)"
```

PR nháp là **sổ đăng ký thấy được ngay**: agent khác tra `gh pr list` sẽ thấy
việc đã có người giữ. Nếu agent dừng giữa chừng, dấu vết vẫn còn.
`AGENT-SYNC.md` **chỉ HUB sửa**. Làm vậy để tránh nhiều agent cùng sửa một
bảng, rebase chồng nhau. HUB đọc PR rồi cập nhật dòng.

## 5. Bước 3–4: cập nhật và bàn giao

- Mỗi mốc thì bình luận vào PR: `⏳ %` kèm commit, hoặc `🔴 CI đỏ` kèm job đỏ.
  Không được ghi ✅ khi CI chưa xanh.
- Xong việc: bỏ draft (`gh pr ready`), điền mẫu PR, ghi số run CI.
- Dừng giữa chừng (hết lượt hoặc hết hạn mức): ghi phần còn treo vào
  `docs/project/handoff/<MÃ>.md`. File này chỉ agent đó sửa nên không xung đột.

## 6. Phía HUB: nghiệm thu và đóng

Khi Thầy nhắn "**<MÃ> xong**":

1. Tra cột 1 của `AGENT-SYNC.md`, hoặc `gh pr list --search "<MÃ> in:title"`,
   để ra số PR và nhánh. **Thầy không phải mở nhánh nào.**
2. Kiểm DoD (`AGENTS.md` §5): file trong phạm vi, CI xanh, test có.
3. Land bằng `gh pr merge <số> --rebase`, rồi cập nhật dòng thành `✅` kèm SHA.
4. PR thừa hoặc trùng thì đóng bằng `gh pr close <số>` kèm lý do.

**Máy kiểm mã trùng** (HUB chạy định kỳ):

```bash
# mã trùng trong bảng (rỗng = tốt)
grep -oE '^\| `?[A-Z]{3,7}-[0-9]{3}-[A-Z0-9-]+`? \|' docs/project/AGENT-SYNC.md | sort | uniq -d
# một mã có hơn 1 PR đang mở (rỗng = tốt)
gh pr list -R Pabhassaracitto/microgems --state open --json title -q '.[].title' \
  | grep -oE '^[A-Z]{3,7}-[0-9]{3}-[A-Z0-9-]+' | sort | uniq -d
```
