# Prompt giao việc: mỗi prompt có MÃ VIỆC để khớp lệnh

Thầy mở một phiên agent Arena mới trên repo `Pabhassaracitto/microgems` rồi dán
**nguyên một khối** dưới đây. Không cần dán thêm ngữ cảnh: agent tự đọc repo.
Giao thức: [`../MA-VIEC-KHOP-LENH.md`](../MA-VIEC-KHOP-LENH.md).

> **Từ 2026-12-10 có cách nhanh hơn:** hòm thư [`../MAILBOX.md`](../MAILBOX.md).
> Thầy chỉ nói một câu "vào hòm thư nhận việc", không phải dán khối nào dưới đây.
>
> **Từ 2026-12-24 (D41 · HUB đổi nhánh):** HUB là `arena/6b629a34-microgems`. Các khối dưới đây là
> lịch sử và còn ghi `arena/fbcf9af0-microgems`; nếu dùng lại thì thay bằng `arena/6b629a34-microgems`.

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

## Đợt 2 (2026-12-09): bảng ưu tiên

| Mã việc | Vùng | Ưu tiên | Lý do |
|---|---|---|---|
| `CONTENT-001-HOIDONG-AD1` | Hội đồng AI | **1** | Đường găng launch: 0/154 `approved`. Cột `ai_1`, nhóm A + D |
| `CONTENT-002-HOIDONG-BC1` | Hội đồng AI | **1** | Cột `ai_1`, nhóm B + C |
| `CONTENT-003-HOIDONG-AD2` | Hội đồng AI | **1** | Cột `ai_2`, nhóm A + D (phiên khác, nên khác mô hình) |
| `CONTENT-004-HOIDONG-BC2` | Hội đồng AI | **1** | Cột `ai_2`, nhóm B + C (phiên khác, nên khác mô hình) |
| `APP-001-REVIEW-PANEL` | App | 2 | PO xác nhận trên điện thoại/web thay vì Sheet (1.4b) |
| `WEB-002-STARTER-PACK` | Web | 2 | Offline 49 Bit thật trên web + kiểm Chromium (1.5, 3.4) |

Sáu việc **khác file nhau** (4 phiếu hội đồng, mỗi phiếu một file riêng), nên mở cả sáu phiên cùng lúc được.
Nếu Arena cho thấy tên mô hình: hai phiên `…AD1`/`…AD2` (và `…BC1`/`…BC2`) nên là **hai mô hình khác nhau**.

---

## CONTENT-001-HOIDONG-AD1 — Hội đồng AI: cột ai_1, nhóm A + D

```
Mã việc: CONTENT-001-HOIDONG-AD1 — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `CONTENT-001-HOIDONG-AD1` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng CONTENT-001-HOIDONG-AD1.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(CONTENT-001-HOIDONG-AD1): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng CONTENT-001-HOIDONG-AD1).

Bước 3 — Làm đúng phiếu docs/project/lanes/CONTENT-001-HOIDONG-AD1.md. Con là MỘT thành viên Hội đồng AI (D32): chấm độc lập cột ai_1 cho nhóm A + D (79 sự thật)
theo 5 tiêu chí trong docs/review/HOI_DONG_AI.md. Không đọc cột ai_*/po_xac_nhan, không mở file của
thành viên khác trong docs/review/hoi_dong/. Chỉ tạo đúng một file kết luận như phiếu ghi. Không chắc
thì chọn SỬA và nói rõ cần kiểm gì, không đoán, không nương tay. Tự kiểm bằng
python3 tool/hoi_dong.py gop --thu <file của con> (phải đủ 79/79 dòng, 0 lỗi).
Không sửa file chỉ HUB được sửa (AGENTS.md §4). Trước khi bỏ draft, gom commit thành 1–3 commit
chính yếu (docs/project/lanes/README.md §2b), chỉ rebase, không merge. Không mở PR vào main, không
tự merge. Ghi số run CI trong PR. Trả lời Thầy bằng tiếng Việt, xưng con.
```

## CONTENT-002-HOIDONG-BC1 — Hội đồng AI: cột ai_1, nhóm B + C

```
Mã việc: CONTENT-002-HOIDONG-BC1 — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `CONTENT-002-HOIDONG-BC1` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng CONTENT-002-HOIDONG-BC1.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(CONTENT-002-HOIDONG-BC1): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng CONTENT-002-HOIDONG-BC1).

Bước 3 — Làm đúng phiếu docs/project/lanes/CONTENT-002-HOIDONG-BC1.md. Con là MỘT thành viên Hội đồng AI (D32): chấm độc lập cột ai_1 cho nhóm B + C (75 sự thật)
theo 5 tiêu chí trong docs/review/HOI_DONG_AI.md. Không đọc cột ai_*/po_xac_nhan, không mở file của
thành viên khác trong docs/review/hoi_dong/. Chỉ tạo đúng một file kết luận như phiếu ghi. Không chắc
thì chọn SỬA và nói rõ cần kiểm gì, không đoán, không nương tay. Tự kiểm bằng
python3 tool/hoi_dong.py gop --thu <file của con> (phải đủ 75/75 dòng, 0 lỗi).
Không sửa file chỉ HUB được sửa (AGENTS.md §4). Trước khi bỏ draft, gom commit thành 1–3 commit
chính yếu (docs/project/lanes/README.md §2b), chỉ rebase, không merge. Không mở PR vào main, không
tự merge. Ghi số run CI trong PR. Trả lời Thầy bằng tiếng Việt, xưng con.
```

## CONTENT-003-HOIDONG-AD2 — Hội đồng AI: cột ai_2, nhóm A + D

```
Mã việc: CONTENT-003-HOIDONG-AD2 — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `CONTENT-003-HOIDONG-AD2` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng CONTENT-003-HOIDONG-AD2.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(CONTENT-003-HOIDONG-AD2): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng CONTENT-003-HOIDONG-AD2).

Bước 3 — Làm đúng phiếu docs/project/lanes/CONTENT-003-HOIDONG-AD2.md. Con là MỘT thành viên Hội đồng AI (D32): chấm độc lập cột ai_2 cho nhóm A + D (79 sự thật)
theo 5 tiêu chí trong docs/review/HOI_DONG_AI.md. Không đọc cột ai_*/po_xac_nhan, không mở file của
thành viên khác trong docs/review/hoi_dong/. Chỉ tạo đúng một file kết luận như phiếu ghi. Không chắc
thì chọn SỬA và nói rõ cần kiểm gì, không đoán, không nương tay. Tự kiểm bằng
python3 tool/hoi_dong.py gop --thu <file của con> (phải đủ 79/79 dòng, 0 lỗi).
Không sửa file chỉ HUB được sửa (AGENTS.md §4). Trước khi bỏ draft, gom commit thành 1–3 commit
chính yếu (docs/project/lanes/README.md §2b), chỉ rebase, không merge. Không mở PR vào main, không
tự merge. Ghi số run CI trong PR. Trả lời Thầy bằng tiếng Việt, xưng con.
```

## CONTENT-004-HOIDONG-BC2 — Hội đồng AI: cột ai_2, nhóm B + C

```
Mã việc: CONTENT-004-HOIDONG-BC2 — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `CONTENT-004-HOIDONG-BC2` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng CONTENT-004-HOIDONG-BC2.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(CONTENT-004-HOIDONG-BC2): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng CONTENT-004-HOIDONG-BC2).

Bước 3 — Làm đúng phiếu docs/project/lanes/CONTENT-004-HOIDONG-BC2.md. Con là MỘT thành viên Hội đồng AI (D32): chấm độc lập cột ai_2 cho nhóm B + C (75 sự thật)
theo 5 tiêu chí trong docs/review/HOI_DONG_AI.md. Không đọc cột ai_*/po_xac_nhan, không mở file của
thành viên khác trong docs/review/hoi_dong/. Chỉ tạo đúng một file kết luận như phiếu ghi. Không chắc
thì chọn SỬA và nói rõ cần kiểm gì, không đoán, không nương tay. Tự kiểm bằng
python3 tool/hoi_dong.py gop --thu <file của con> (phải đủ 75/75 dòng, 0 lỗi).
Không sửa file chỉ HUB được sửa (AGENTS.md §4). Trước khi bỏ draft, gom commit thành 1–3 commit
chính yếu (docs/project/lanes/README.md §2b), chỉ rebase, không merge. Không mở PR vào main, không
tự merge. Ghi số run CI trong PR. Trả lời Thầy bằng tiếng Việt, xưng con.
```

## APP-001-REVIEW-PANEL — Bảng duyệt cho PO trong bản xem trước (Plan 1.4b)

```
Mã việc: APP-001-REVIEW-PANEL — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `APP-001-REVIEW-PANEL` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng APP-001-REVIEW-PANEL.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(APP-001-REVIEW-PANEL): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng APP-001-REVIEW-PANEL).

Bước 3 — Làm đúng phiếu docs/project/lanes/APP-001-REVIEW-PANEL.md. Màn "Bảng duyệt" CHỈ có ở bản xem trước (bản release không có
lối vào). PO đánh dấu xác nhận dòng peer_reviewed rồi sao chép danh sách cho HUB. Không sửa asset nội dung.
Không sửa file chỉ HUB được sửa (AGENTS.md §4). Trước khi bỏ draft, gom commit thành 1–3 commit
chính yếu (docs/project/lanes/README.md §2b), chỉ rebase, không merge. Không mở PR vào main, không
tự merge. Ghi số run CI trong PR. Trả lời Thầy bằng tiếng Việt, xưng con.
```

## WEB-002-STARTER-PACK — Gói 49 Bit offline trên web + kiểm offline bằng Chromium (Plan 1.5, 3.4)

```
Mã việc: WEB-002-STARTER-PACK — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `WEB-002-STARTER-PACK` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng WEB-002-STARTER-PACK.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(WEB-002-STARTER-PACK): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng WEB-002-STARTER-PACK).

Bước 3 — Làm đúng phiếu docs/project/lanes/WEB-002-STARTER-PACK.md. Nút tải gói (tải dần, tiếp tục được) trong service worker
và Flutter; workflow mới web-e2e.yml kiểm offline bằng Playwright/Chromium. Không thêm package (cần thì ghi PR).
Không sửa file chỉ HUB được sửa (AGENTS.md §4). Trước khi bỏ draft, gom commit thành 1–3 commit
chính yếu (docs/project/lanes/README.md §2b), chỉ rebase, không merge. Không mở PR vào main, không
tự merge. Ghi số run CI trong PR. Trả lời Thầy bằng tiếng Việt, xưng con.
```

## WEB-003-MEDIA-CACHE — Giữ gói media offline qua các lần cập nhật web

```
Mã việc: WEB-003-MEDIA-CACHE — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `WEB-003-MEDIA-CACHE` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng WEB-003-MEDIA-CACHE.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(WEB-003-MEDIA-CACHE): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng WEB-003-MEDIA-CACHE).

Bước 3 — Làm đúng phiếu docs/project/lanes/WEB-003-MEDIA-CACHE.md. Tách cache media bền khỏi cache shell theo
build, có hash để chỉ tải lại file đã đổi; mở rộng kiểm Chromium trong web-e2e.yml.
Không sửa file chỉ HUB được sửa (AGENTS.md §4). Trước khi bỏ draft, gom commit thành 1–3 commit
chính yếu (docs/project/lanes/README.md §2b), chỉ rebase, không merge. Không mở PR vào main, không
tự merge. Bỏ draft (gh pr ready) khi xong. Ghi số run CI trong PR. Trả lời Thầy bằng tiếng Việt, xưng con.
```

## CONTENT-005-SUA-HOIDONG — Sửa 69 dòng Hội đồng yêu cầu SỬA + tách chú giải (D36)

```
Mã việc: CONTENT-005-SUA-HOIDONG — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `CONTENT-005-SUA-HOIDONG` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng CONTENT-005-SUA-HOIDONG.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(CONTENT-005-SUA-HOIDONG): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng CONTENT-005-SUA-HOIDONG).

Bước 3 — Làm đúng phiếu docs/project/lanes/CONTENT-005-SUA-HOIDONG.md. Đọc D36 trong docs/DECISIONS_v2.1.md trước.
Sửa đúng 69 dòng có SỬA, tách câu chú giải sang chu_giai_vi/chu_giai_nguon (không bịa nguồn), đặt lại
self_checked và xoá cột ai_* của dòng đã đổi, giữ nguyên 85 dòng ĐẠT kép, ghi nhật ký đủ 69 dòng.
Không sửa file chỉ HUB được sửa (AGENTS.md §4), trừ quyền phiếu ghi rõ. Trước khi bỏ draft, gom
commit thành 1–3 commit chính yếu (docs/project/lanes/README.md §2b), chỉ rebase, không merge.
Không mở PR vào main, không tự merge. Xong thì bỏ draft (gh pr ready) và ghi số run CI trong PR;
mọi commit phải nằm trong PR, không push lẻ sau khi PR đã land. Trả lời Thầy bằng tiếng Việt, xưng con.
```

## APP-002-CHU-GIAI-TOGGLE — Công tắc hiện/ẩn chú giải, mặc định ẩn (D36)

```
Mã việc: APP-002-CHU-GIAI-TOGGLE — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `APP-002-CHU-GIAI-TOGGLE` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng APP-002-CHU-GIAI-TOGGLE.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(APP-002-CHU-GIAI-TOGGLE): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng APP-002-CHU-GIAI-TOGGLE).

Bước 3 — Làm đúng phiếu docs/project/lanes/APP-002-CHU-GIAI-TOGGLE.md. Thêm trường chu_giai_vi/chu_giai_nguon vào model, công tắc
"Hiện chú giải" mặc định tắt; buổi học của bé không bao giờ hiện chú giải. Không sửa assets/data.
Không sửa file chỉ HUB được sửa (AGENTS.md §4), trừ quyền phiếu ghi rõ. Trước khi bỏ draft, gom
commit thành 1–3 commit chính yếu (docs/project/lanes/README.md §2b), chỉ rebase, không merge.
Không mở PR vào main, không tự merge. Xong thì bỏ draft (gh pr ready) và ghi số run CI trong PR;
mọi commit phải nằm trong PR, không push lẻ sau khi PR đã land. Trả lời Thầy bằng tiếng Việt, xưng con.
```

## IMG-002-BIT-34 — 34 ảnh Bit còn lại

```
Mã việc: IMG-002-BIT-34 — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `IMG-002-BIT-34` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng IMG-002-BIT-34.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(IMG-002-BIT-34): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng IMG-002-BIT-34).

Bước 3 — Làm đúng phiếu docs/project/lanes/IMG-002-BIT-34.md. Đọc trước file bàn giao ảnh mà phiếu trỏ tới. Dùng
ảnh mẫu assets/bits/snp2.4.webp, lô 10 ảnh mỗi lượt, commit + push sau mỗi lô.
Không sửa file chỉ HUB được sửa (AGENTS.md §4), trừ quyền phiếu ghi rõ. Trước khi bỏ draft, gom
commit thành 1–3 commit chính yếu (docs/project/lanes/README.md §2b), chỉ rebase, không merge.
Không mở PR vào main, không tự merge. Xong thì bỏ draft (gh pr ready) và ghi số run CI trong PR;
mọi commit phải nằm trong PR, không push lẻ sau khi PR đã land. Trả lời Thầy bằng tiếng Việt, xưng con.
```

---

## Đợt 4 (2026-12-10): bảng ưu tiên

| Mã việc | Vùng | Ưu tiên | Lý do |
|---|---|---|---|
| `CONTENT-006-HOIDONG-V2A` | Nội dung | **1** | Hội đồng vòng 2, cột ai_1: 69 dòng đã sửa. Đường găng tới launch |
| `CONTENT-007-HOIDONG-V2B` | Nội dung | **1** | Hội đồng vòng 2, cột ai_2: chạy song song, độc lập với V2A |
| `IMG-003-VE-LAI-DC11` | Ảnh | 2 | Vẽ lại 1 ảnh có bố cục chữ thập |

Ba việc chạy song song được. Nên giao V2A và V2B cho hai phiên khác nhau, nếu được thì khác mô hình.

---

## CONTENT-006-HOIDONG-V2A — Hội đồng AI vòng 2: cột ai_1, 69 dòng đã sửa

```
Mã việc: CONTENT-006-HOIDONG-V2A — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `CONTENT-006-HOIDONG-V2A` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng CONTENT-006-HOIDONG-V2A.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(CONTENT-006-HOIDONG-V2A): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng CONTENT-006-HOIDONG-V2A).

Bước 3 — Làm đúng phiếu docs/project/lanes/CONTENT-006-HOIDONG-V2A.md. Con là MỘT thành viên Hội đồng AI vòng 2 (D32): chấm độc lập cột ai_1 cho 69 dòng
trong docs/review/vong2_danh_sach.txt, theo 5 tiêu chí của docs/review/HOI_DONG_AI.md và tiêu chí
D36 trong phiếu. Không đọc cột ai_*/po_xac_nhan, không mở file của thành viên khác trong
docs/review/hoi_dong/. Chỉ tạo đúng một file kết luận như phiếu ghi. Không chắc thì chọn SỬA và
nói rõ cần kiểm gì, không đoán, không nương tay. Tự kiểm bằng
python3 tool/hoi_dong.py gop --thu <file của con> (đủ 69 dòng, 0 lỗi).
Không sửa file chỉ HUB được sửa (AGENTS.md §4). Trước khi bỏ draft, gom commit thành 1–3 commit
chính yếu (docs/project/lanes/README.md §2b), chỉ rebase, không merge. Không mở PR vào main, không
tự merge. Xong thì bỏ draft (gh pr ready) và ghi số run CI trong PR; mọi commit phải nằm trong PR,
không push lẻ sau khi PR đã land. Trả lời Thầy bằng tiếng Việt, xưng con.
```

---

## CONTENT-007-HOIDONG-V2B — Hội đồng AI vòng 2: cột ai_2, 69 dòng đã sửa

```
Mã việc: CONTENT-007-HOIDONG-V2B — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `CONTENT-007-HOIDONG-V2B` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng CONTENT-007-HOIDONG-V2B.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(CONTENT-007-HOIDONG-V2B): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng CONTENT-007-HOIDONG-V2B).

Bước 3 — Làm đúng phiếu docs/project/lanes/CONTENT-007-HOIDONG-V2B.md. Con là MỘT thành viên Hội đồng AI vòng 2 (D32): chấm độc lập cột ai_2 cho 69 dòng
trong docs/review/vong2_danh_sach.txt, theo 5 tiêu chí của docs/review/HOI_DONG_AI.md và tiêu chí
D36 trong phiếu. Không đọc cột ai_*/po_xac_nhan, không mở file của thành viên khác trong
docs/review/hoi_dong/. Chỉ tạo đúng một file kết luận như phiếu ghi. Không chắc thì chọn SỬA và
nói rõ cần kiểm gì, không đoán, không nương tay. Tự kiểm bằng
python3 tool/hoi_dong.py gop --thu <file của con> (đủ 69 dòng, 0 lỗi).
Không sửa file chỉ HUB được sửa (AGENTS.md §4). Trước khi bỏ draft, gom commit thành 1–3 commit
chính yếu (docs/project/lanes/README.md §2b), chỉ rebase, không merge. Không mở PR vào main, không
tự merge. Xong thì bỏ draft (gh pr ready) và ghi số run CI trong PR; mọi commit phải nằm trong PR,
không push lẻ sau khi PR đã land. Trả lời Thầy bằng tiếng Việt, xưng con.
```

---

## IMG-003-VE-LAI-DC11 — Vẽ lại ảnh dc11

```
Mã việc: IMG-003-VE-LAI-DC11 — dự án MicroGems.

Bước 0 — XƯNG DANH (bắt buộc, trước mọi việc khác): câu ĐẦU TIÊN trong báo cáo đầu tiên con gửi
Thầy phải đúng mẫu, nguyên văn:
  CON NHẬN `IMG-003-VE-LAI-DC11` — nhánh `<tên nhánh của con, lấy bằng git branch --show-current>`
Lý do: Thầy không nhớ được chuỗi hex của nhánh; thiếu câu này thì sau khi nghiệm thu không biết
đóng nhánh nào. Các báo cáo sau chỉ cần mở đầu bằng IMG-003-VE-LAI-DC11.

Bước 1 — Rebase nhánh phiên của con lên origin/arena/fbcf9af0-microgems (HUB điều phối), rồi đọc
AGENTS.md và docs/project/MA-VIEC-KHOP-LENH.md. Tra sổ đúng mục 3 của giao thức. Nếu đã có người
giữ việc này thì DỪNG và báo Thầy.

Bước 2 — Đăng ký bằng PR nháp đúng mục 4 của giao thức (commit rỗng
"chore(IMG-003-VE-LAI-DC11): CON NHẬN — đăng ký", PR draft vào arena/fbcf9af0-microgems, tiêu đề
bắt đầu bằng IMG-003-VE-LAI-DC11).

Bước 3 — Làm đúng phiếu docs/project/lanes/IMG-003-VE-LAI-DC11.md. Vẽ lại đúng một ảnh assets/bits/dc11.webp theo phong cách A
(mẫu assets/bits/snp2.4.webp), không bố cục chữ thập, rồi chuẩn hóa bằng tool/image_kit.py.
Không sửa file chỉ HUB được sửa (AGENTS.md §4). Trước khi bỏ draft, gom commit thành 1–3 commit
chính yếu (docs/project/lanes/README.md §2b), chỉ rebase, không merge. Không mở PR vào main, không
tự merge. Xong thì bỏ draft (gh pr ready) và ghi số run CI trong PR; mọi commit phải nằm trong PR,
không push lẻ sau khi PR đã land. Trả lời Thầy bằng tiếng Việt, xưng con.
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
