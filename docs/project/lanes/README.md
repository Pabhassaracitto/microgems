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

Đọc [`AGENTS.md`](../../../AGENTS.md) (quy tắc vàng và file chỉ HUB được sửa),
rồi đọc **đúng phiếu lane của bạn**.

## 2. Commit và PR

1. Commit nhỏ, tiêu đề tiếng Việt: `feat(L1): …`, `fix(L2): …`, `test(L2): …`, `docs(L3): …`.
2. Không merge commit, không `git pull`. Trước khi mở hoặc cập nhật PR:
   `git fetch origin arena/fbcf9af0-microgems && git rebase origin/arena/fbcf9af0-microgems`,
   rồi `git push --force-with-lease` lên **nhánh của bạn**.
3. Mở PR: `gh pr create --base arena/fbcf9af0-microgems --fill`, rồi sửa nội dung
   theo mẫu `.github/pull_request_template.md`.
4. **Không tự merge PR.** HUB kiểm rồi land bằng `--rebase` để lịch sử thẳng.
5. PR nhỏ và land được: hơn 1 PR mỗi lane là bình thường (ví dụ L1 chia "khung
   code + 10 ảnh mẫu", rồi "39 ảnh còn lại").

## 3. Báo tiến độ (không được im lặng)

- Mở PR **sớm**, dạng draft cũng được, ngay khi có commit đầu tiên. HUB đọc PR
  để cập nhật [`AGENT-SYNC.md`](../AGENT-SYNC.md).
- Mỗi lượt làm việc kết thúc bằng một bình luận PR: đã xong gì, commit, số run
  CI, phần còn lại.
- Bị chặn thì ghi rõ chặn bởi cái gì (file nào, quyết định nào) trong PR.
  Sau 2 lượt chưa có trả lời thì **chọn phương án an toàn mặc định**, ghi
  `⚠️ tự quyết vì quá hạn`, rồi làm tiếp.

## 4. DoD

Xem `AGENTS.md` §5. Tóm tắt: chỉ sửa file trong phạm vi · có test · CI xanh (ghi
số run) · PR theo mẫu · ghi rõ phần chưa kiểm máy thật.

## 5. Danh sách lane

| Lane | Phiếu | Ghi chú |
|---|---|---|
| L1 | [L1-anh-bit.md](L1-anh-bit.md) | Ảnh 49 thẻ tên Bit, theo hướng mỹ thuật D35 |
| L2 | [L2-test-android.md](L2-test-android.md) | Test usecase/repo + workflow build Android |
| L3 | [L3-offline-dung-luong.md](L3-offline-dung-luong.md) | Đo dung lượng gói + offline/PWA web |

Câu nhắn mẫu để Thầy gửi cho agent: [PROMPTS.md](PROMPTS.md).
