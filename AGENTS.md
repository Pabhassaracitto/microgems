# AGENTS.md: đọc file này trước khi làm việc trên MicroGems

> Dành cho mọi AI agent (Arena, Claude Code, Cursor…). Đọc mất khoảng 5 phút.
> Owner là **Thầy** (Pabhassaracitto). Agent xưng **con**, gọi owner là **Thầy**,
> và viết báo cáo, commit, tài liệu bằng **tiếng Việt**.

> **Nhận việc:** đọc hòm thư [`docs/project/MAILBOX.md`](docs/project/MAILBOX.md)
> trên nhánh HUB `arena/fbcf9af0-microgems` (đọc từ origin, không đọc bản cũ trong
> worktree), nhận thư 📬 cổ nhất còn trống và làm đúng quy trình trong hòm.

## 1. Dự án là gì

MicroGems là app Flutter dạy Tam Tạng Theravāda theo phương pháp Glenn Doman.
App có 2 chế độ: **Bé** (thẻ nhanh) và **Hành giả** (ôn chủ động SM-2, D22).
Phạm vi MVP gồm 49 Bit và 154 sự thật Level 1–3 (D23/D24).

- Kế hoạch và tiến độ: [`Plan.md`](Plan.md)
- Đặc tả: [`docs/SPEC_v2.0_DEPLOYMENT.md`](docs/SPEC_v2.0_DEPLOYMENT.md)
- Quyết định D22–D35: [`docs/DECISIONS_v2.1.md`](docs/DECISIONS_v2.1.md)
- **Điều phối nhiều agent:** [`docs/project/AGENT-SYNC.md`](docs/project/AGENT-SYNC.md)
  (bảng tiến độ / sổ khớp lệnh), [`docs/project/MA-VIEC-KHOP-LENH.md`](docs/project/MA-VIEC-KHOP-LENH.md)
  (mã việc + xưng danh) và [`docs/project/lanes/`](docs/project/lanes/README.md) (phiếu việc)

> **Bước 0 bắt buộc:** câu đầu tiên trong báo cáo đầu tiên gửi Thầy là
> **"CON NHẬN `<MÃ VIỆC>` — nhánh `arena/<sha>-microgems`"**. Sau đó tra sổ và đăng ký
> bằng PR nháp trước khi viết code (MA-VIEC-KHOP-LENH §2–4). Không có mã việc thì
> không làm: hỏi Thầy/HUB. **Máy kiểm việc này:** `pr-identity.yml` đỏ nếu câu khai
> trong thân PR lệch mã hoặc lệch nhánh thật; `ma_viec_guard.py --check` đỏ nếu sổ hoặc prompt sai.

## 2. Mô hình nhánh (D35)

```
nhánh agent (arena/<id>-microgems) ──PR──▶ HUB arena/fbcf9af0-microgems ──PR──▶ main ──▶ GitHub Pages
```

- **HUB = `arena/fbcf9af0-microgems`.** Đây là agent điều phối và là cổng duy nhất
  đưa code vào `main`.
- Agent làm trên **nhánh phiên của mình** và mở PR **vào HUB, không bao giờ vào `main`**.
- Trước khi làm, nhánh của agent phải chứa tip HUB. Nếu chưa có:
  `git fetch origin arena/fbcf9af0-microgems && git rebase origin/arena/fbcf9af0-microgems`.
- **Lịch sử TUYẾN TÍNH** (Thầy chốt 2026-12-09): không merge commit, không `git pull`
  (pull tạo merge). Chỉ dùng rebase. Chỉ force-push **nhánh của mình**
  (`--force-with-lease`). CI `linear-history.yml` báo đỏ nếu nhánh hoặc PR có merge commit.
- HUB land PR **chỉ bằng `gh pr merge <số> --rebase`**. Không dùng `--merge` hay `--squash`.
- Khi HUB phát hành lên `main` (rebase-merge thì SHA đổi), HUB **đồng bộ lại HUB theo
  `main`** rồi báo các PR đang mở. Lúc đó agent chạy lại
  `git fetch origin arena/fbcf9af0-microgems && git rebase origin/arena/fbcf9af0-microgems`.
  Commit đã lên `main` sẽ được git tự bỏ qua vì trùng patch.

## 3. Quy tắc vàng (vi phạm thì dừng lại, ghi vào PR, không tự quyết)

1. **D21: khoá phạm vi.** Không thêm tính năng ngoài Spec cho tới khi ra mắt MVP 49 Bit.
   Việc nào không có trong phiếu lane thì hỏi HUB.
2. **D26: gate `approved`.** Bản release chỉ hiện level có `qa_status = approved`.
   Không nới gate này. Bản xem trước dùng `MICROGEMS_CONTENT_PREVIEW=true`.
3. **D29: nội dung.** Pali trích nguyên văn CST (VRI). Tiếng Việt là **diễn ý**,
   không chép bản dịch có bản quyền. Agent không tự sửa câu chữ Pháp trong
   `assets/data/*.json`; muốn đề xuất thì ghi vào PR.
4. **D18:** không thổi phồng điểm, tiến độ hay kết quả. Chưa kiểm thì ghi "chưa kiểm".
5. **Không dùng Linear.** Bảng việc nằm trong repo.
6. **Sandbox không có Flutter/Dart.** Muốn compile hay test thì push rồi đọc CI
   (`.github/workflows/web-preview.yml`). Log thì đọc qua annotations:
   `gh api repos/Pabhassaracitto/microgems/check-runs/<job_id>/annotations`.
   Không dùng được `gh run view --log` (bị EOF).
7. **D37: giấy phép.** Mọi đóng góp vào repo mặc nhiên theo `LICENSE` (mã, PolyForm
   Noncommercial 1.0.0) và `LICENSE-CONTENT` (nội dung, CC BY-NC-SA 4.0). Không chép mã hay
   nội dung có giấy phép không tương thích; thêm nguồn bên thứ ba thì ghi nguồn và giấy phép
   vào PR để HUB cập nhật `NOTICE`.

## 4. File chỉ HUB được sửa (đây là những file dễ gây xung đột)

| File / thư mục | Lý do |
|---|---|
| `Plan.md`, `README.md`, `AGENTS.md`, `docs/DECISIONS_v2.1.md`, `docs/project/**` | Tiến độ và quyết định có một nguồn duy nhất |
| `docs/hub/HUB-MAILBOX.md` | Hòm thư đa dự án (MicroView ⇄ MicroGems ⇄ In4Up): chỉ cổng của dự án được sửa |
| `assets/data/**`, `docs/review/**` | Nội dung Pháp và hồ sơ Hội đồng (D29/D32) |
| `assets/audio/**`, `docs/audio/**`, `tool/audio_kit.py` | Giọng `voice-01` chỉ có trong phiên HUB, nên agent khác không đọc cùng giọng được (D34) |
| `pubspec.yaml`, `pubspec.lock` | Cần thêm package thì ghi vào PR, HUB thêm |
| `LICENSE`, `LICENSE-CONTENT`, `NOTICE` | Giấy phép dự án (D37) |
| `.github/workflows/web-preview.yml` | CI chính |

Cần đổi một file trong bảng trên thì ghi yêu cầu cụ thể vào PR, HUB sẽ làm.

**Ngoại lệ (file riêng của từng việc, không ai khác sửa nên không xung đột):**
`docs/project/handoff/<MÃ>.md` (bàn giao khi hết lượt) và `docs/review/hoi_dong/<MÃ>.md`
(kết luận của một thành viên Hội đồng AI, lane `CONTENT-00x-HOIDONG-…`).
Lane `CONTENT-005-SUA-HOIDONG` và lane `CONTENT-011-SUA-VONG2` được sửa `assets/data/**` và `docs/review/review_nhom_*.csv`
trong thời gian giữ việc (D36). HUB không sửa song song các file đó.
Lane `CONTENT-008-KIEM-TRICH-DAN` được ghi `docs/review/kiem_trich_dan/**`; lane
`CONTENT-009-TEN-VIET-49` được ghi `docs/review/ten_viet/**`. Lane `TEST-002-HIEU-NANG` được
thêm đúng dev dependency `integration_test` (sdk) vào `pubspec.yaml`/`pubspec.lock`.

## 5. Định nghĩa "xong" (DoD) cho mọi PR

1. Chỉ sửa file thuộc phiếu lane (`git diff --name-only origin/arena/fbcf9af0-microgems`).
2. Có test tự động khoá hành vi mới (`test/**`). Nếu không test được thì PR phải nói rõ lý do.
3. CI `Web preview build` trên nhánh của mình xanh: content gate, `flutter analyze`
   0 error, test pass, build web đạt. Trong PR ghi **số run**.
4. PR theo mẫu `.github/pull_request_template.md`: đã làm gì, chưa làm gì, rủi ro,
   cách Thầy kiểm nhanh. Phần chưa kiểm được trên máy thật thì ghi "chưa kiểm máy thật".
5. Trong lúc làm: commit nhỏ, push thường xuyên. **Trước khi bỏ draft: gom thành 1–3
   commit chính yếu** (test / code / tài liệu), subject tiếng Việt mang mã việc, dạng
   `feat(IMG-001-BIT-49): …`. Cách gom: `docs/project/lanes/README.md` §2b.
   Tiêu đề PR bắt đầu bằng mã việc.

## 6. Mẹo kỹ thuật đã đúc kết

- Sửa Dart bằng script thì phải kiểm lại `import` và cặp ngoặc trước khi push.
  CI analyze bắt lỗi nhưng mất khoảng 2 phút mỗi vòng.
- Asset Flutter **không tự đóng gói thư mục con**. Vì vậy dùng tên file phẳng,
  ví dụ `assets/audio/<bit>_l1_vi.mp3` (D34).
- `AssetCatalog.has(path)` cho biết asset có trong gói hay không. Thiếu ảnh thì app
  hiện chữ, thiếu audio thì app hiện chữ để cha mẹ đọc.
- Font: Noto Sans đã đóng gói (dấu tiếng Việt và Pali). Đừng đổi.
