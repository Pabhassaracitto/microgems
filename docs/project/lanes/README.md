# Phiếu việc cho agent: luật chung (đọc trong 5 phút)

## 1. Bạn làm ở đâu

| Thứ | Giá trị |
|---|---|
| HUB (nhánh cha, đích PR) | `arena/fbcf9af0-microgems` |
| Đích cuối | `main`. **Chỉ HUB** đưa lên, bạn không mở PR vào `main` |
| Nhánh của bạn | nhánh phiên Arena cấp (`arena/<id>-microgems`) |
| CI | `Web preview build`, chạy mỗi lần push `arena/**` |

Bước đầu phiên:

```bash
git fetch origin arena/fbcf9af0-microgems
git rebase origin/arena/fbcf9af0-microgems   # nhánh của bạn phải chứa tip HUB
```

Đọc [`AGENTS.md`](../../../AGENTS.md) (quy tắc vàng và file chỉ HUB được sửa) và
[`MA-VIEC-KHOP-LENH.md`](../MA-VIEC-KHOP-LENH.md): xưng danh **"CON NHẬN `<MÃ>` — nhánh …"**,
tra sổ, đăng ký bằng PR nháp. Sau đó đọc **đúng phiếu `<MÃ>.md` của bạn**.

## 2. Commit và PR

1. Commit đầu tiên là commit rỗng đăng ký: `chore(<MÃ>): CON NHẬN — đăng ký`. Các commit sau
   nhỏ, tiêu đề tiếng Việt mang mã việc: `feat(IMG-001-BIT-49): …`, `test(TEST-001-ANDROID-CI): …`.
2. Không merge commit, không `git pull`. Trước khi mở hoặc cập nhật PR:
   `git fetch origin arena/fbcf9af0-microgems && git rebase origin/arena/fbcf9af0-microgems`,
   rồi `git push --force-with-lease` lên **nhánh của bạn**.
3. PR mở **ngay từ đầu** (dạng draft, tiêu đề bắt đầu bằng mã việc). Khi xong thì
   `gh pr ready` và điền mẫu `.github/pull_request_template.md`.
4. **Không tự merge PR.** HUB kiểm rồi land bằng `--rebase` để lịch sử thẳng.
5. PR nhỏ và land được: hơn 1 PR mỗi việc là bình thường (ví dụ IMG-001 chia "khung
   code + 5 ảnh mẫu", rồi "44 ảnh còn lại"). Mọi PR của một việc đều mang cùng mã việc.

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

Prompt giao việc (có mã việc và Bước 0 xưng danh): [PROMPTS.md](PROMPTS.md).
