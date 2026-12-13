# Giao thức "KHỚP LỆNH": mã việc và xưng danh

> Kế thừa từ In4Up (`docs/project/MA-VIEC-KHOP-LENH.md`), rút gọn cho MicroGems.
> Mục đích: (1) Thầy không phải nhớ chuỗi hex của nhánh; (2) agent mới tra một
> lệnh là biết việc của mình đã có ai làm chưa; (3) HUB biết đóng đúng PR/nhánh.

## 0. Giao việc nhanh: hòm thư (từ 2026-12-10)

Thầy không phải dán prompt nữa. HUB viết mỗi việc thành một **thư** trong
[`MAILBOX.md`](MAILBOX.md) (có dòng máy đọc được `> CẤP VIỆC: \`<MÃ>\``). Thầy chỉ
nói với agent mới **một câu** "vào hòm thư nhận việc" (câu đầy đủ ở đầu `MAILBOX.md`
và trên trang Notion "MicroGems — Hòm thư giao việc"). Agent tự chọn thư 📬 cổ nhất,
chống trùng 3 lớp, rồi đi tiếp các bước 0–4 dưới đây như cũ. Khối prompt trong
`lanes/PROMPTS.md` vẫn giữ, dùng khi muốn dán tay.

## 1. Mã việc

Định dạng `<VÙNG>-<SỐ>-<VIỆC>`: viết HOA, nối bằng gạch, không dấu cách, không dấu tiếng Việt.

- `<VÙNG>` gồm 3–6 ký tự. Hiện dùng: `HUB`, `AUDIO`, `IMG`, `TEST`, `WEB`, `CONTENT`, `APP`.
- `<SỐ>` là số thứ tự trong vùng, 3 chữ số: `001`, `002`…
- `<VIỆC>` gồm 2–3 từ nói đúng việc, ví dụ `BIT-49`, `ANDROID-CI`, `OFFLINE-SIZE`.

**Mã việc phải giống hệt nhau từng ký tự ở 4 chỗ:**

1. **Tiêu đề prompt** Thầy gửi agent, và tên file phiếu `docs/project/lanes/<MÃ>.md`.
2. **Subject commit đầu tiên** của nhánh: lúc đăng ký là `chore(IMG-001-BIT-49): CON NHẬN — đăng ký`.
   Sau khi gom commit (lanes/README §2b) là `feat(IMG-001-BIT-49): …`. Lúc nào cũng mang mã.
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
gh pr create --draft --base arena/fbcf9af0-microgems --title "$MA — <tên việc>" --body "**CON NHẬN \`$MA\` — nhánh \`$(git branch --show-current)\`**"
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
3. Land:
   - PR **đã gom** đúng 1–3 commit chính yếu thì dùng `gh pr merge <số> --rebase`
     (**không bao giờ** `--merge`/`--squash`).
   - PR **chưa gom** (còn commit đăng ký rỗng, `fix`/`ci` lẻ): HUB gom khi land.
     Dùng `git checkout origin/<nhánh> -- <file theo nhóm>` rồi commit thành 1–3
     commit có mã việc, `--author` giữ tác giả. Sau đó kiểm **file khớp tuyệt đối**
     (`git diff --quiet HEAD origin/<nhánh> -- <files>`), push, và đóng PR kèm SHA.
     Trước đó phải kiểm nhánh không đụng file HUB đã đổi kể từ merge-base của nó.
   Rồi cập nhật dòng thành `✅` kèm SHA.
4. PR thừa hoặc trùng thì đóng bằng `gh pr close <số>` kèm lý do.

## 6b. Phát hành HUB lên `main`: luôn tuyến tính

GitHub không có nút merge kiểu fast-forward. "Rebase and merge" giữ lịch sử thẳng
nhưng **viết lại SHA**. Vì vậy mỗi lần phát hành gồm 4 bước:

```bash
# 1. PR HUB → main (đi qua cổng pr-identity như mọi PR)
gh pr create -R Pabhassaracitto/microgems --base main --head arena/fbcf9af0-microgems \
  --title "HUB-001-ORCHESTRATE — Phát hành <nội dung>" \
  --body "**CON NHẬN \`HUB-001-ORCHESTRATE\` — nhánh \`arena/fbcf9af0-microgems\`** …"
# 2. land tuyến tính
gh pr merge <số> --rebase
# 3. đồng bộ HUB theo main: commit trùng patch tự rơi, HUB = main (+ commit mới hơn nếu có)
git fetch origin && git rebase origin/main
git log --oneline origin/main..HEAD   # chỉ còn commit CHƯA phát hành (thường rỗng)
git diff --stat origin/main HEAD       # nếu dòng trên rỗng thì dòng này PHẢI rỗng
git push --force-with-lease origin arena/fbcf9af0-microgems
# 4. bình luận vào mọi PR agent đang mở: "HUB đã đồng bộ main — rebase lại lên HUB"
```

**Nhịp phát hành:** chỉ đưa lên `main` theo **mốc**, ví dụ khi đủ bộ audio một giọng
hoặc khi có một lô việc đã land, không phải sau mỗi PR. Mỗi lần mất khoảng 1 phút
của HUB. Agent đang mở PR chỉ phải rebase lại 1 lần; git tự bỏ commit trùng patch.

**Cách giữ nguyên SHA (tuỳ chọn):** sau lần phát hành đầu tiên, HUB đã nằm trên `main`.
Từ đó Thầy có thể tự đẩy fast-forward bằng một lệnh, không cần PR và không phải
đồng bộ lại: `git fetch origin && git push origin origin/arena/fbcf9af0-microgems:main`.
Nếu không phải fast-forward, git sẽ từ chối, nên lệnh này an toàn. HUB không tự làm
cách này, vì luật phiên chỉ cho HUB đẩy lên nhánh của mình.

4 merge commit cũ trên `main` (PR #1–#4, tới `150067f`) được miễn, vì không viết
lại lịch sử đã công khai. Từ sau mốc đó, `linear-history.yml` báo đỏ ngay khi có
merge commit mới trên `main`, HUB, nhánh agent hoặc PR.

## 7. Cổng máy (chạy thật trong CI, không phải lệnh chép trong tài liệu)

| Cổng | Chạy ở đâu | Kiểm gì |
|---|---|---|
| `tool/ma_viec_guard.py --check` | `web-preview.yml`, **mọi push** `arena/**` và `main`, không lọc path, **ngay sau checkout, trước Flutter** (đỏ sau khoảng 1 giây) | (1) mã trùng trong bảng · (2) mã sai dạng hoặc vùng lạ · (3) mã mồ côi (prompt hoặc phiếu không có dòng; prompt thiếu phiếu) · (4) prompt khai báo lệch · (5) prompt thiếu câu xưng danh |
| `tool/ma_viec_guard.py --pr` | `pr-identity.yml`, mọi PR (mở, sửa tiêu đề/thân, push thêm) | tiêu đề PR bắt đầu bằng mã · thân PR có "CON NHẬN `<MÃ>` — nhánh `<nhánh>`" · **mã khai == mã tiêu đề · nhánh khai == nhánh thật của PR** · mã đã được HUB mở |
| `tool/hop_thu.py --kiem` (+ `tool/test_hop_thu.py`) | `web-preview.yml`, cùng bước với `--check` | hòm thư giao việc [`MAILBOX.md`](MAILBOX.md) khớp sổ: thư 📬 ⇔ mã ⬜, mỗi mã ⬜ có phiếu (trừ HUB/AUDIO) có thư, mỗi thư đúng một dòng `> CẤP VIỆC:`, không còn chỗ giữ chỗ `<...>`; 13 ca thử phá |
| `linear-history.yml` | mọi push `main`/`arena/**` và mọi PR (kiểm đúng commit đầu PR) | 0 merge commit kể từ `150067f` |
| `tool/test_ma_viec_guard.py` | chạy ngay trước cổng `--check` | **thử phá** 6 kiểu (nhân đôi dòng bảng, lệch 1 ký tự, xoá câu xưng danh, mã rác, vùng lạ, prompt mồ côi) đều phải ĐỎ; thiếu file thì phải XANH và không tự tạo file; 8 ca PR (lệch nhánh, lệch mã, mẫu chưa điền…) |
| `cong-noi-dung.yml` · job **Trích dẫn Pali ↔ CST** | push `arena/**`, `main` và **mọi PR** khi đổi `assets/data/**`, `assets/audio/**`, `docs/audio/**`, `docs/review/**`, `tool/**` (TEST-003) | `tool/test_kiem_trich_dan.py` rồi `tool/kiem_trich_dan.py --khong-ghi`: **đỏ** nếu có dòng MỘT PHẦN / KHÔNG KHỚP / KHÔNG MỞ ĐƯỢC NGUỒN so với CST, hoặc lệch định dạng trích dẫn D36 §2 (annotation nêu đúng `bit#level`). XML CST tải từng file qua `gh api` với `GH_TOKEN: ${{ github.token }}`, **cache theo danh sách mã CST rút từ `source_note`** (20 file, ~12 MB) → 13 giây khi có cache |
| `cong-noi-dung.yml` · job **Thuật ngữ · audio tiếng Việt** | cùng trigger với job trên, chạy **song song** | `tool/test_kiem_thuat_ngu.py` + `tool/test_audio_kiem.py`, rồi `tool/kiem_thuat_ngu.py` cho cả `danh_sach_AB.txt` và `danh_sach_CD.txt` (đỏ nếu thiếu dòng, lặp, khoá lạ, dòng ĐỔI thiếu "cũ → mới \| nguồn:"), rồi `tool/audio_kit.py status --kiem` — **đỏ** nếu clip đã thu **cũ** so với `fact_vi` (sửa chữ quên làm lại audio), file đã thu bị **mất**, loại đã thu một phần còn **thiếu sót**, hoặc file mp3 lạ. Clip của loại **chưa thu lần nào** (bộ Pali chờ người đọc, D25) không làm đỏ — nếu không, mọi PR đều đỏ oan |
| `tool/test_audio_kiem.py` | chạy ngay trước cổng `status --kiem` | **thử phá** trên repo tạm (không đụng dữ liệu thật): đổi 1 chữ `fact_vi` → ĐỎ (clip cũ); xoá 1 mp3 đã thu → ĐỎ (mất file); loại đã thu một phần mà thiếu clip → ĐỎ; file mp3 lạ → ĐỎ; chưa thu bộ Pali → vẫn XANH; `status` không cờ `--kiem` giữ nguyên hành vi cũ (thoát 0) |

Nhánh chưa có file sổ hoặc prompt thì cổng **xanh** (bỏ qua phép kiểm cần file
đó), để không đỏ oan rồi bị tắt cổng.

**Đối chiếu số hiệu với In4Up/MicroView.** Ba dự án dùng chung tên skill, và số
phép kiểm [1]–[6] của In4Up là số chung. Cổng ở đây đánh số theo thứ tự riêng, nên
bảng dưới quy đổi. Thêm phép [7] trở đi thì báo qua hòm thư Notion để giữ dãy số
không lệch.

| Số chung | Ý nghĩa | Ở MicroGems |
|---|---|---|
| [1] | mã lệch / sai dạng | `--check` (2) |
| [2] | nhân đôi (dòng bảng, khối prompt) | `--check` (1) |
| [3] | mồ côi | `--check` (3) |
| [4] | mất câu xưng danh | `--check` (5); khai lệch mã trong prompt là (4) |
| [5] | mất card kanban | *không áp dụng*: MicroGems không có kanban, sổ AGENT-SYNC là nơi duy nhất |
| [6] | khai sai nhánh | `--pr`: nhánh khai trong **thân PR** == `PR_HEAD` |

Phép [6] ở đây đọc **thân của chính PR đó**, không quét các file log khác trong
cây. Vì vậy không mắc lỗi đỏ oan mà MicroView gặp khi nhiều agent cùng ghi log
vào nhánh cổng (thư Notion 2026-12-09).

## 8. Dọn nhánh đã hấp thụ

`python3 tool/don_nhanh.py` mặc định **chỉ liệt kê**. Nhánh được coi là đã hấp
thụ khi thoả một trong hai tiêu chí:

1. là tổ tiên của HUB;
2. mọi file nhánh đã đổi đều **khớp tuyệt đối** với bản trên HUB (land bằng rebase,
   squash, gom hoặc path-checkout).

`git cherry` (patch-id) chỉ là thông tin phụ, **không bao giờ đủ một mình**, vì nó
khớp cả patch đã bị revert về sau. In4Up đo: 158 nhánh "hấp thụ" theo patch-id,
nhưng chỉ 19 nhánh khi đòi thêm file khớp.

An toàn:
- repo **shallow** thì dừng với exit 3 (chạy `git fetch --unshallow origin` trước);
- lệnh git lỗi thì **GIỮ**;
- luôn dùng ref đầy đủ `refs/remotes/origin/<nhánh>`;
- **ghi trạng thái TRƯỚC, xoá SAU**: chỉ xoá nhánh mà sổ AGENT-SYNC trên HUB đã ghi
  ✅/🚀/😴 cho đúng nhánh đó. Nhánh chưa có trong sổ (đã push nhưng chưa khai) thì GIỮ.

Chỉ đề xuất **XOÁ** khi đã hấp thụ, **không còn PR mở**, im lặng ≥ 3 ngày, và sổ
đã ghi. Muốn xoá thật thì chạy `--xoa`; việc này do Thầy làm sau khi xem bảng.
