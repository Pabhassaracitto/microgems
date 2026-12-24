# Phiếu việc cho agent: luật chung (đọc trong 5 phút)

## 1. Bạn làm ở đâu

| Thứ | Giá trị |
|---|---|
| HUB (nhánh cha, đích PR) | `arena/6b629a34-microgems` |
| Đích cuối | `main`. **Chỉ HUB** đưa lên, bạn không mở PR vào `main` |
| Nhánh của bạn | nhánh phiên Arena cấp (`arena/<id>-microgems`) |
| CI | `Web preview build`, chạy mỗi lần push `arena/**` |

Bước đầu phiên:

```bash
git fetch origin arena/6b629a34-microgems
git rebase origin/arena/6b629a34-microgems   # nhánh của bạn phải chứa tip HUB
```

Đọc [`AGENTS.md`](../../../AGENTS.md) (quy tắc vàng và file chỉ HUB được sửa) và
[`MA-VIEC-KHOP-LENH.md`](../MA-VIEC-KHOP-LENH.md): xưng danh **"CON NHẬN `<MÃ>` — nhánh …"**,
tra sổ, đăng ký bằng PR nháp. Sau đó đọc **đúng phiếu `<MÃ>.md` của bạn**.

## 2. Commit và PR

1. Commit đầu tiên là commit rỗng đăng ký: `chore(<MÃ>): CON NHẬN — đăng ký`. Trong lúc làm,
   commit nhỏ thoải mái (tiêu đề mang mã việc). **Trước khi bỏ draft thì gom lại** (§2b).
2. Không merge commit, không `git pull`. Trước khi mở hoặc cập nhật PR:
   `git fetch origin arena/6b629a34-microgems && git rebase origin/arena/6b629a34-microgems`,
   rồi `git push --force-with-lease` lên **nhánh của bạn**.
3. PR mở **ngay từ đầu** (dạng draft, tiêu đề bắt đầu bằng mã việc). Khi xong thì
   `gh pr ready` và điền mẫu `.github/pull_request_template.md`.
4. **Không tự merge PR.** HUB kiểm rồi land bằng `--rebase` để lịch sử thẳng.
5. PR nhỏ và land được: hơn 1 PR mỗi việc là bình thường (ví dụ IMG-001 chia "khung
   code + 5 ảnh mẫu", rồi "44 ảnh còn lại"). Mọi PR của một việc đều mang cùng mã việc.

## 2b. Gom commit trước khi bỏ draft (lịch sử gọn, sạch)

Trong lúc làm, cứ commit nhỏ và push thường xuyên, vì push là bản sao lưu.
**Trước khi `gh pr ready`**, gom lại thành **1–3 commit chính yếu**. Mỗi commit là
một phần logic trọn vẹn, ví dụ "test", "code", "tài liệu/ảnh". Subject mang mã việc:

```bash
git fetch origin arena/6b629a34-microgems
git rebase origin/arena/6b629a34-microgems          # đứng trên tip HUB
git reset --soft origin/arena/6b629a34-microgems    # giữ thay đổi, bỏ các commit lẻ
git reset                                           # bỏ stage để add theo nhóm
git add test/ && git commit -m "test(<MÃ>): …"       # nhóm 1
git add lib/ tool/ && git commit -m "feat(<MÃ>): …"  # nhóm 2
git add -A && git commit -m "docs(<MÃ>): …"          # nhóm 3 (phần còn lại, nếu có)
git push --force-with-lease                          # CHỈ nhánh của con
```

- Commit rỗng "CON NHẬN — đăng ký" **rơi đi khi gom**, như vậy là đúng. Việc đăng ký
  đã có PR nháp giữ. Sau khi gom, commit đầu tiên của nhánh vẫn mang mã việc.
- Không gom tất cả thành 1 commit khổng lồ nếu PR có nhiều phần khác nhau, vì sẽ khó
  kiểm. Cũng không để lại `wip`, `fix typo`, `thử lại CI`.
- Mỗi commit sau khi gom phải để repo ở trạng thái build được. CI chạy lại sau
  force-push; ghi số run **sau khi gom** vào PR.

## 3. Báo tiến độ (không được im lặng)

- PR nháp chính là sổ đăng ký. HUB đọc PR để cập nhật [`AGENT-SYNC.md`](../AGENT-SYNC.md).
- Mỗi lượt làm việc kết thúc bằng một bình luận PR mở đầu bằng mã việc: đã xong gì, commit, số run
  CI, phần còn lại.
- Hết lượt giữa chừng: ghi phần còn treo vào `docs/project/handoff/<MÃ>.md`.
- Bị chặn thì ghi rõ chặn bởi cái gì (file nào, quyết định nào) trong PR.
  Sau 2 lượt chưa có trả lời thì **chọn phương án an toàn mặc định**, ghi
  `⚠️ tự quyết vì quá hạn`, rồi làm tiếp.

## 4. DoD

Xem `AGENTS.md` §5. Tóm tắt: chỉ sửa file trong phạm vi · có test · CI xanh (ghi
số run) · PR theo mẫu · ghi rõ phần chưa kiểm máy thật.

## 5. Danh sách lane

| Mã việc | Phiếu | Ghi chú |
|---|---|---|
| `IMG-001-BIT-49` | [IMG-001-BIT-49.md](IMG-001-BIT-49.md) | Ảnh 49 Bit, theo hướng mỹ thuật D35 |
| `TEST-001-ANDROID-CI` | [TEST-001-ANDROID-CI.md](TEST-001-ANDROID-CI.md) | Test usecase/repo + workflow build Android |
| `WEB-001-OFFLINE-SIZE` | [WEB-001-OFFLINE-SIZE.md](WEB-001-OFFLINE-SIZE.md) | Đo dung lượng gói + offline/PWA web |
| `CONTENT-001-HOIDONG-AD1` | [CONTENT-001-HOIDONG-AD1.md](CONTENT-001-HOIDONG-AD1.md) | Hội đồng AI cột `ai_1`, nhóm A + D (79 sự thật) |
| `CONTENT-002-HOIDONG-BC1` | [CONTENT-002-HOIDONG-BC1.md](CONTENT-002-HOIDONG-BC1.md) | Hội đồng AI cột `ai_1`, nhóm B + C (75 sự thật) |
| `CONTENT-003-HOIDONG-AD2` | [CONTENT-003-HOIDONG-AD2.md](CONTENT-003-HOIDONG-AD2.md) | Hội đồng AI cột `ai_2`, nhóm A + D (79 sự thật) |
| `CONTENT-004-HOIDONG-BC2` | [CONTENT-004-HOIDONG-BC2.md](CONTENT-004-HOIDONG-BC2.md) | Hội đồng AI cột `ai_2`, nhóm B + C (75 sự thật) |
| `APP-001-REVIEW-PANEL` | [APP-001-REVIEW-PANEL.md](APP-001-REVIEW-PANEL.md) | Bảng duyệt cho PO trong bản xem trước (Plan 1.4b) |
| `WEB-002-STARTER-PACK` | [WEB-002-STARTER-PACK.md](WEB-002-STARTER-PACK.md) | Gói 49 Bit offline trên web + kiểm offline bằng Chromium trong CI (Plan 1.5, 3.4) |
| `WEB-003-MEDIA-CACHE` | [WEB-003-MEDIA-CACHE.md](WEB-003-MEDIA-CACHE.md) | Giữ gói media offline qua các lần cập nhật web |
| `CONTENT-005-SUA-HOIDONG` | [CONTENT-005-SUA-HOIDONG.md](CONTENT-005-SUA-HOIDONG.md) | Sửa 69 dòng SỬA + tách chú giải (D36) |
| `APP-002-CHU-GIAI-TOGGLE` | [APP-002-CHU-GIAI-TOGGLE.md](APP-002-CHU-GIAI-TOGGLE.md) | Công tắc chú giải, mặc định ẩn |
| `IMG-002-BIT-34` | [IMG-002-BIT-34.md](IMG-002-BIT-34.md) | 34 ảnh còn lại |
| `CONTENT-006-HOIDONG-V2A` | [CONTENT-006-HOIDONG-V2A.md](CONTENT-006-HOIDONG-V2A.md) | Hội đồng vòng 2, cột ai_1, 69 dòng |
| `CONTENT-007-HOIDONG-V2B` | [CONTENT-007-HOIDONG-V2B.md](CONTENT-007-HOIDONG-V2B.md) | Hội đồng vòng 2, cột ai_2, 69 dòng |
| `IMG-003-VE-LAI-DC11` | [IMG-003-VE-LAI-DC11.md](IMG-003-VE-LAI-DC11.md) | Vẽ lại ảnh dc11 |
| `CONTENT-008-KIEM-TRICH-DAN` | [CONTENT-008-KIEM-TRICH-DAN.md](CONTENT-008-KIEM-TRICH-DAN.md) | Máy kiểm trích dẫn Pali 154 sự thật (Verified_Citations_v1) |
| `CONTENT-009-TEN-VIET-49` | [CONTENT-009-TEN-VIET-49.md](CONTENT-009-TEN-VIET-49.md) | Đề xuất chuẩn hoá tên Việt 49 Bit theo HT. Thích Minh Châu |
| `CONTENT-010-GIAY-PHEP` | [CONTENT-010-GIAY-PHEP.md](CONTENT-010-GIAY-PHEP.md) | Bản kiểm tra giấy phép v1 (Plan 0.3) |
| `TEST-002-HIEU-NANG` | [TEST-002-HIEU-NANG.md](TEST-002-HIEU-NANG.md) | Công cụ đo hiệu năng D27 + 60 FPS |
| `WEB-004-WEBKIT-FIREFOX` | [WEB-004-WEBKIT-FIREFOX.md](WEB-004-WEBKIT-FIREFOX.md) | Kiểm offline trên WebKit (gần Safari) và Firefox |
| `APP-003-VONG-DOI-D28` | [APP-003-VONG-DOI-D28.md](APP-003-VONG-DOI-D28.md) | Đối chiếu Lifecycle + Dashboard với MicroView PRD v4.0 |
| `CONTENT-011-SUA-VONG2` | [CONTENT-011-SUA-VONG2.md](CONTENT-011-SUA-VONG2.md) | Sửa 22 dòng Hội đồng vòng 2 còn SỬA |
| `CONTENT-012-NOTICE` | [CONTENT-012-NOTICE.md](CONTENT-012-NOTICE.md) | Kiểm kê giấy phép package gián tiếp + bản nháp NOTICE |
| `CONTENT-013-THU-XIN-PHEP` | [CONTENT-013-THU-XIN-PHEP.md](CONTENT-013-THU-XIN-PHEP.md) | Bản nháp thư xin phép VRI và đơn vị giữ bản dịch HT. Minh Châu |
| `APP-004-NGUON-GIAY-PHEP` | [APP-004-NGUON-GIAY-PHEP.md](APP-004-NGUON-GIAY-PHEP.md) | Mục "Nguồn & giấy phép" trong app (D37) |
| `CONTENT-014-HOIDONG-V3A` | [CONTENT-014-HOIDONG-V3A.md](CONTENT-014-HOIDONG-V3A.md) | Hội đồng vòng 3, cột ai_1, 22 dòng |
| `CONTENT-015-HOIDONG-V3B` | [CONTENT-015-HOIDONG-V3B.md](CONTENT-015-HOIDONG-V3B.md) | Hội đồng vòng 3, cột ai_2, 22 dòng |
| `CONTENT-016-SUA-TRICH-DAN` | [CONTENT-016-SUA-TRICH-DAN.md](CONTENT-016-SUA-TRICH-DAN.md) | Xử lý 7 dòng lệch trích dẫn + lệch định dạng D36 §2 |
| `CONTENT-017-HOIDONG-V4A` | [CONTENT-017-HOIDONG-V4A.md](CONTENT-017-HOIDONG-V4A.md) | Hội đồng vòng 4, cột ai_1, 3 dòng |
| `CONTENT-018-HOIDONG-V4B` | [CONTENT-018-HOIDONG-V4B.md](CONTENT-018-HOIDONG-V4B.md) | Hội đồng vòng 4, cột ai_2, 3 dòng |
| `CONTENT-019-HOIDONG-V5A` | [CONTENT-019-HOIDONG-V5A.md](CONTENT-019-HOIDONG-V5A.md) | Hội đồng vòng 5, cột ai_1, dc2#3 + dc11#3 |
| `CONTENT-020-HOIDONG-V5B` | [CONTENT-020-HOIDONG-V5B.md](CONTENT-020-HOIDONG-V5B.md) | Hội đồng vòng 5, cột ai_2, dc2#3 + dc11#3 |
| `CONTENT-021-THUAT-NGU-AB` | [CONTENT-021-THUAT-NGU-AB.md](CONTENT-021-THUAT-NGU-AB.md) | Rà thuật ngữ theo HT. Thích Minh Châu, nhóm A + B |
| `CONTENT-022-THUAT-NGU-CD` | [CONTENT-022-THUAT-NGU-CD.md](CONTENT-022-THUAT-NGU-CD.md) | Rà thuật ngữ theo HT. Thích Minh Châu, nhóm C + D |
| `CONTENT-023-HOIDONG-V6A` | [CONTENT-023-HOIDONG-V6A.md](CONTENT-023-HOIDONG-V6A.md) | Hội đồng vòng 6, cột ai_1, 6 dòng đổi theo D40 |
| `CONTENT-024-HOIDONG-V6B` | [CONTENT-024-HOIDONG-V6B.md](CONTENT-024-HOIDONG-V6B.md) | Hội đồng vòng 6, cột ai_2, 6 dòng đổi theo D40 |
| `CONTENT-025-HOIDONG-V7A` | [CONTENT-025-HOIDONG-V7A.md](CONTENT-025-HOIDONG-V7A.md) | Hội đồng vòng 7, cột ai_1, 3 dòng sửa theo vòng 6 |
| `CONTENT-026-HOIDONG-V7B` | [CONTENT-026-HOIDONG-V7B.md](CONTENT-026-HOIDONG-V7B.md) | Hội đồng vòng 7, cột ai_2, 3 dòng sửa theo vòng 6 |
| `CONTENT-027-VERIFIED-V2` | [CONTENT-027-VERIFIED-V2.md](CONTENT-027-VERIFIED-V2.md) | Bản nháp Verified_Citations_v2.pdf chờ ký (tiêu chí launch #5) |
| `CONTENT-028-TEN-VIET-D40` | [CONTENT-028-TEN-VIET-D40.md](CONTENT-028-TEN-VIET-D40.md) | Xét lại tên Việt 49 Bit theo D40, chỉ đề xuất (Plan 0.5) |
| `CONTENT-029-NHAT-QUAN-VI` | [CONTENT-029-NHAT-QUAN-VI.md](CONTENT-029-NHAT-QUAN-VI.md) | Rà nhất quán chữ Việt toàn gói, chỉ đề xuất |
| `CONTENT-030-GOI-DUYET-PO` | [CONTENT-030-GOI-DUYET-PO.md](CONTENT-030-GOI-DUYET-PO.md) | Gói duyệt PO: 150 dòng peer_reviewed → approved (tiêu chí #2, #4) |
| `TEST-003-CI-CONG-NOI-DUNG` | [TEST-003-CI-CONG-NOI-DUNG.md](TEST-003-CI-CONG-NOI-DUNG.md) | Workflow CI chạy kiem_trich_dan, test thuật ngữ, kiểm audio cũ |
| `APP-005-DON-ANALYZE` | [APP-005-DON-ANALYZE.md](APP-005-DON-ANALYZE.md) | Dọn cảnh báo flutter analyze, không đổi hành vi |
| `WEB-005-WEBKIT-SW-FLAKE` | [WEB-005-WEBKIT-SW-FLAKE.md](WEB-005-WEBKIT-SW-FLAKE.md) | Sửa lỗi chập chờn E2E WebKit SW |
| `TEST-004-CHECKLIST-THIET-BI` | [TEST-004-CHECKLIST-THIET-BI.md](TEST-004-CHECKLIST-THIET-BI.md) | Phiếu đo máy thật cho Thầy (Plan 3.3, 3.4) |

Prompt giao việc (có mã việc và Bước 0 xưng danh): [PROMPTS.md](PROMPTS.md).
