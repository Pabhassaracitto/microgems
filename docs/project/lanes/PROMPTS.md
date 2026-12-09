# Prompt giao việc: mỗi prompt có MÃ VIỆC để khớp lệnh

Thầy mở một phiên agent Arena mới trên repo `Pabhassaracitto/microgems` rồi dán
**nguyên một khối** dưới đây. Không cần dán thêm ngữ cảnh: agent tự đọc repo.
Giao thức: [`../MA-VIEC-KHOP-LENH.md`](../MA-VIEC-KHOP-LENH.md).

| Mã việc | Vùng | Ưu tiên | Lý do |
|---|---|---|---|
| `TEST-001-ANDROID-CI` | Test + CI | **1** | Phần Android (nhắc giờ học) chưa được build lần nào. Có CI Android thì mọi việc sau được kiểm luôn |
| `WEB-001-OFFLINE-SIZE` | Web | **2** | Nhỏ, độc lập, cho số đo dung lượng trước khi thêm ảnh |
| `IMG-001-BIT-49` | Ảnh | **3** | Nhiều file nhất, cần Thầy chọn phong cách ở ảnh đầu |

Ba việc **khác vùng file hoàn toàn**, nên chạy song song được cả ba.

---

## TEST-001-ANDROID-CI — Test usecase/repo + CI build APK Android

```
Mã việc: TEST-001-ANDROID-CI — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `TEST-001-ANDROID-CI` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng TEST-001-ANDROID-CI.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(TEST-001-ANDROID-CI): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng TEST-001-ANDROID-CI).

Bước 3 — Làm đúng phiếu docs/project/lanes/TEST-001-ANDROID-CI.md. Không sửa file chỉ HUB được sửa
(AGENTS.md §4). Trước khi bỏ draft, gom commit thành 1–3 commit chính yếu
(docs/project/lanes/README.md §2b), chỉ rebase, không merge. Không mở PR vào main, không tự merge. Ghi số run CI trong PR. Trả lời Thầy bằng
tiếng Việt, xưng con.
```

## WEB-001-OFFLINE-SIZE — Dung lượng gói + offline/PWA web

```
Mã việc: WEB-001-OFFLINE-SIZE — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `WEB-001-OFFLINE-SIZE` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng WEB-001-OFFLINE-SIZE.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(WEB-001-OFFLINE-SIZE): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng WEB-001-OFFLINE-SIZE).

Bước 3 — Làm đúng phiếu docs/project/lanes/WEB-001-OFFLINE-SIZE.md. Không sửa file chỉ HUB được
sửa (AGENTS.md §4). Trước khi bỏ draft, gom commit thành 1–3 commit chính yếu
(docs/project/lanes/README.md §2b), chỉ rebase, không merge. Không mở PR vào main, không tự merge. Ghi số run CI trong PR. Trả lời Thầy bằng
tiếng Việt, xưng con.
```

## IMG-001-BIT-49 — Ảnh 49 Bit

```
Mã việc: IMG-001-BIT-49 — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `IMG-001-BIT-49` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng IMG-001-BIT-49.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(IMG-001-BIT-49): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng IMG-001-BIT-49).

Bước 3 — Làm đúng phiếu docs/project/lanes/IMG-001-BIT-49.md: ảnh đầu tiên (Mangala) cho Thầy chọn
phong cách, sau đó làm các ảnh còn lại theo ảnh mẫu. Không sửa file chỉ HUB được sửa
(AGENTS.md §4). Trước khi bỏ draft, gom commit thành 1–3 commit chính yếu
(docs/project/lanes/README.md §2b), chỉ rebase, không merge. Không mở PR vào main, không tự merge. Ghi số run CI trong PR. Trả lời Thầy bằng
tiếng Việt, xưng con.
```

---

## Khi agent báo xong

Thầy chỉ cần nhắn HUB: **"`<MÃ VIỆC>` xong"**, ví dụ "TEST-001-ANDROID-CI xong".
HUB tra mã ra PR và nhánh, nghiệm thu, land, đóng, rồi cập nhật `AGENT-SYNC.md`.
Thầy không phải mở nhánh nào.

## Việc HUB giữ lại (không giao agent khác)

- `AUDIO-001-VOICE01`: audio tiếng Việt giọng `voice-01`. Giọng này chỉ có trong
  phiên HUB. Nếu Thầy có giọng Thiền Tâm Đức thì gửi file `lo_XX.mp3` cho HUB
  (`docs/audio/lo_doc/HUONG_DAN.md`).
- Nội dung Pháp (`assets/data`), hồ sơ Hội đồng AI, quyết định D, Plan, đưa lên `main`.

## Mở việc mới

Chỉ HUB đặt mã việc mới: thêm dòng `⬜` vào `AGENT-SYNC.md`, tạo phiếu
`lanes/<MÃ>.md`, thêm khối prompt vào file này. Agent không tự đặt mã.
