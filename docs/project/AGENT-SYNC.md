# AGENT-SYNC: bảng tiến độ liên agent

> Thầy chỉ cần đọc **file này** để biết ai đang làm gì và tới đâu, không phải mở
> từng nhánh. **Chỉ HUB sửa file này** (`arena/fbcf9af0-microgems`). Agent báo
> tiến độ trong **PR** theo mẫu; HUB chép vào đây khi đọc PR hoặc khi land.
>
> Luật: chỉ ghi những gì **đã push**. Chưa push thì không có dòng. Ô ✅ chỉ có
> khi CI xanh.

## Ký hiệu trạng thái

`⬜ chưa giao` · `🟡 đã giao, chưa có commit` · `⏳ đang làm` (kèm commit gần nhất)
· `🔵 PR mở, chờ HUB` · `✅ đã land vào HUB` · `🚀 đã lên main/Pages` · `🚫 bị chặn`
(kèm lý do) · `🔴 CI đỏ` · `😴 im lặng` (quá 2 lượt hoặc 24 giờ không cập nhật thì
HUB thu hồi lane)

## Bảng lane

| Lane | Việc | Nhánh agent | Trạng thái | Commit / PR | CI | Chặn bởi |
|---|---|---|---|---|---|---|
| HUB | Điều phối · audio giọng `voice-01` (87/203) · land PR · đưa lên `main` | `arena/fbcf9af0-microgems` | ⏳ | xem `git log` | 🟢 | Hạn mức TTS mỗi lượt |
| L1 | Ảnh 49 thẻ tên Bit ([phiếu](lanes/L1-anh-bit.md)) | — | ⬜ | — | — | — |
| L2 | Test usecase/repo + CI build Android ([phiếu](lanes/L2-test-android.md)) | — | ⬜ | — | — | — |
| L3 | Dung lượng + offline/PWA ([phiếu](lanes/L3-offline-dung-luong.md)) | — | ⬜ | — | — | — |

## Thứ tự land dự kiến

L2 → L3 → L1. Lý do: L2 thêm CI Android, nên các lane sau được kiểm luôn trên
Android. L1 nặng file nhất nên land cuối, khi đã có số đo dung lượng từ L3.
Lane nào xong trước thì land trước, miễn là không đụng file của lane khác.

## Đưa lên `main` (Pages công khai)

HUB mở PR `HUB → main` khi **cả bộ audio tiếng Việt cùng một giọng `voice-01`**
(D34) và các lane đã land đều xanh. Pages chỉ build từ `main` (D33).

## Nhật ký (chỉ thêm, không xoá)

- 2026-12-03 · HUB · Mở mô hình nhiều agent (D35). Mở 3 lane L1–L3. HUB tip
  `dd7ea43`: AC-37 nạp sẵn audio và AC-51 nhắc giờ học đã xanh CI.
