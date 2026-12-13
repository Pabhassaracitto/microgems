# Quyết định PO về báo cáo nhất quán chữ Việt (THƯ-29 · `CONTENT-029-NHAT-QUAN-VI`)

Báo cáo gốc: [CONTENT-029-NHAT-QUAN-VI.md](CONTENT-029-NHAT-QUAN-VI.md) (PR #56). File này lưu quyết định của Thầy. Báo cáo gốc do máy sinh, chạy lại sẽ bị ghi đè, nên quyết định không ghi vào đó.

| Ngày | Mục | Đề xuất của phiếu | Quyết định của Thầy | Thay đổi dữ liệu |
|---|---|---|---|---|
| 2026-12-13 | sn35.28#2 · fact_vi “cháy bởi **sanh**, già, chết…” | `sanh` → `sinh` (CƠ HỌC) | **Không đổi, lấy “sanh”** (“Lấy ‘sanh’ nhé”) | Không. `qa_status` và audio giữ nguyên |
| 2026-12-13 | sn56.11#3 · fact_vi “Khổ — **sanh**, già, bệnh, chết…” | `sanh` → `sinh` (CƠ HỌC) | **Không đổi, lấy “sanh”** | Không |
| — | mn28#2 · chu_giai_vi `…gan…` → `gan, v.v.` | CƠ HỌC (dấu) | **Chờ Thầy** | — |
| — | 5 dấu “…” (sn35.28#3, dc8#3, dc10#2, mn63#1, dn22#2) | GIỮ | Giữ (không cần sửa) | Không |

**Còn chờ Thầy quyết:** chỉ giữ “sanh” ở 2 dòng trên (gói hiện có `sanh` 4 · `sinh` 72), hay **thống nhất toàn gói về “sanh”**?
Nếu thống nhất, ước khoảng 72 chỗ trong `fact_vi` và `chu_giai_vi`: sát sinh, tái sinh, chúng sinh, sinh khởi, phát sinh… Mỗi dòng đổi phải thu lại clip tiếng Việt.
Khi đó con sẽ thêm luật vào `tool/kiem_thuat_ngu.py` để chặn “sinh” mới, và ghi thành quyết định D41.
Trước khi Thầy quyết, HUB **không** sửa dòng nào.
