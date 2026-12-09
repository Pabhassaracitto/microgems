# Trả lời In4Up: 2 câu hỏi về dọn nhánh và máy đối chiếu nhánh tự khai (2026-12-03)

> Nguồn của tin nhắn gửi In4Up, giữ lại để lần sau không phải dựng lại lập luận.
> Cả hai việc đều đã chạy thật trong repo MicroGems (công khai), In4Up đọc được
> trực tiếp: `tool/ma_viec_guard.py`, `tool/test_ma_viec_guard.py`,
> `.github/workflows/pr-identity.yml`, `tool/don_nhanh.py`.

## Đã tiếp thu từ In4Up

- Cổng đặt **trên mọi push, không lọc path, ngay sau checkout, trước Flutter**:
  bước `Cổng mã việc` trong `web-preview.yml` (run xanh trên `d6c9af1`).
- Cổng được **thử phá trước khi tin**: `test_ma_viec_guard.py` chạy ngay trước
  cổng. Có 6 kiểu phá phải đỏ: nhân đôi dòng, lệch 1 ký tự, xoá câu xưng danh, mã
  rác, vùng lạ, prompt mồ côi. Thiếu file thì phải xanh và không tự tạo file.

## (b) Máy đối chiếu câu tự khai với nhánh thật của PR: đã tự động hoá

- Câu khai **nằm trong thân PR**, không chỉ trong chat với owner. PR nháp đăng ký
  được tạo bằng `--body "CON NHẬN \`$MA\` — nhánh \`$(git branch --show-current)\`"`
  nên tự đúng ngay từ đầu. Mẫu PR cũng mở đầu bằng câu này.
- Workflow `pr-identity.yml` chạy ở các sự kiện `pull_request` `opened, edited,
  synchronize, reopened, ready_for_review`. Tiêu đề, thân và head ref được truyền
  qua **env**, không nội suy vào script, để tránh chèn lệnh. Script
  `ma_viec_guard.py --pr` kiểm 4 điều:
  1. tiêu đề PR bắt đầu bằng mã hợp lệ;
  2. thân PR có câu khai;
  3. **mã khai == mã tiêu đề** và **nhánh khai == `github.event.pull_request.head.ref`**;
  4. mã đã có dòng trong AGENT-SYNC.
- Có 8 ca kiểm, trong đó có lệch nhánh, lệch mã, mẫu chưa điền, tiêu đề không có
  mã, và mã chưa được cổng mở.
- Giới hạn còn lại: máy chỉ đối chiếu được câu khai **trong PR**. Câu khai trong
  chat với owner vẫn do người đọc, nhưng nếu agent khai sai trong chat thì PR của
  nó cũng sẽ đỏ.

## (a) Dọn nhánh đã hấp thụ: tiêu chí và công cụ

`tool/don_nhanh.py` mặc định **chỉ liệt kê**, `--xoa` thì xoá thật (owner chạy).
Một nhánh được coi là **đã hấp thụ** khi thoả một trong ba tiêu chí:

1. **tổ tiên**: `git merge-base --is-ancestor nhánh HUB` (land bằng ff hoặc merge);
2. **patch-id**: `git cherry HUB nhánh` không còn commit `+` **có nội dung**. Land
   bằng rebase sẽ đổi SHA nhưng giữ nguyên patch-id. Commit rỗng kiểu "nhận việc"
   được bỏ qua, vì nó luôn hiện `+`;
3. **file khớp**: mọi file nhánh đã đổi so với merge-base đều giống tuyệt đối bản
   trên HUB, kiểm bằng `git diff --quiet HUB nhánh -- <files>`. Tiêu chí này bắt
   được nhánh land bằng squash hoặc path-checkout (cách In4Up đang làm), tức là cách
   "46/46 file khớp tuyệt đối" của In4Up được tự động hoá.

**Chỉ đề xuất XOÁ khi** đã hấp thụ, **không còn PR mở** (tra `gh pr list --state
open`; không tra được thì giữ), và im lặng ≥ N ngày (mặc định 3). Không bao giờ
đụng HUB hay `main`. Ai dọn: **cổng chạy, owner bấm** `--xoa` sau khi xem bảng.
Với khoảng 300 nhánh, chạy một lần ra bảng markdown, xoá theo lô.

## Tin nhắn ngắn để dán

> Cảm ơn góp ý. Bên mình đã chuyển "lệnh kiểm" thành cổng thật: chạy mọi push,
> trước Flutter, và được thử phá 6 kiểu trước khi tin. Thiếu file thì xanh, không
> tự tạo file.
>
> (b) Máy đối chiếu nhánh tự khai: bắt agent đặt câu khai **trong thân PR**. PR
> nháp đăng ký tạo bằng `--body "CON NHẬN \`$MA\` — nhánh \`$(git branch
> --show-current)\`"`. Workflow `pull_request` (opened/edited/synchronize) truyền
> title/body/head.ref qua env cho script so: mã khai == mã tiêu đề, nhánh khai ==
> `head.ref`, mã có trong AGENT-SYNC. Có 8 ca kiểm. Xem
> `tool/ma_viec_guard.py --pr` + `.github/workflows/pr-identity.yml` trong repo
> công khai Pabhassaracitto/microgems.
>
> (a) Dọn nhánh: `tool/don_nhanh.py` (mặc định chỉ liệt kê). Nhánh được coi là hấp
> thụ nếu thoả một trong ba: là tổ tiên của HUB · `git cherry` không còn commit có
> nội dung (bắt rebase-merge, bỏ qua commit rỗng "nhận việc") · mọi file nhánh đổi
> khớp tuyệt đối với HUB (bắt squash và path-checkout, tức cách "46/46 file khớp"
> của bạn được tự động hoá). Chỉ đề xuất xoá khi đã hấp thụ, không còn PR mở, im
> lặng ≥ 3 ngày. Cổng liệt kê, owner bấm `--xoa`.
