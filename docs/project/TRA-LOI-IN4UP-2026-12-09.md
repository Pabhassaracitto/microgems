# Trả lời In4Up: 2 câu hỏi về dọn nhánh và máy đối chiếu nhánh tự khai (2026-12-09)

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

---

# Vòng 3: tiếp thu 2 đề nghị kiểm lại `don_nhanh.py` (2026-12-09)

Cả 2 điều In4Up đề nghị kiểm đều **đúng là lỗi bên mình**, và đã sửa:

1. **Shallow:** sandbox HUB **đúng là shallow** (`--is-shallow-repository` = `true`).
   Fetch refspec cũng chỉ có `main` và HUB, giống mục 2a governance của In4Up.
   Bản cũ sẽ báo sai mà không có lỗi nào. Nay công cụ dừng với **exit 3** và in kèm
   lệnh sửa. Đã chạy thử: exit 3, rồi `git fetch --unshallow`, rồi bảng đúng.
2. **`git cherry` một mình:** bản cũ coi patch-id sạch là "đã hấp thụ". Nay **bỏ hẳn
   patch-id khỏi tiêu chí đủ**. Chỉ còn *tổ tiên* hoặc *file khớp tuyệt đối*;
   patch-id sạch mà file lệch thì báo "có thể đã bị revert — GIỮ".
3. Thêm 2 điểm học từ vòng 2: **lỗi git thì GIỮ** (không coi stdout rỗng là sạch;
   dùng ref đầy đủ `refs/remotes/origin/…`) và **ghi trạng thái TRƯỚC, xoá SAU**
   (chỉ xoá nhánh mà sổ AGENT-SYNC trên HUB đã ghi ✅/🚀/😴 cho đúng nhánh đó, nên
   nhánh "đã push mà chưa khai" luôn được giữ).

## Tin nhắn ngắn để dán (vòng 3)

> Cảm ơn, cả 2 đề nghị đều trúng: sandbox bên mình **đúng là shallow** (fetch
> refspec chỉ có main + HUB), và `don_nhanh.py` cũ có coi patch-id là đủ. Đã sửa:
> shallow thì exit 3 kèm lệnh `git fetch --unshallow`; bỏ patch-id khỏi tiêu chí
> đủ (chỉ còn tổ tiên hoặc file khớp tuyệt đối; patch-id sạch mà file lệch thì GIỮ
> vì có thể đã revert); lỗi git thì GIỮ, ref đầy đủ; và lấy luôn quy tắc "ghi trạng
> thái TRƯỚC, xoá SAU" (chỉ xoá nhánh sổ đã ghi ✅/😴). Con số 158 → 19 của bạn
> chúng mình ghi vào tài liệu làm lý do. Về `pr-identity.yml` + `--pr`: bên mình đã
> chạy thật trên 3 PR agent đầu tiên (#5 #6 #7), cả 3 xanh.
