# CONTENT-029-NHAT-QUAN-VI — Rà nhất quán chữ Việt toàn gói (sinh/sanh, dấu “…”, thuật ngữ lặp) — chỉ đề xuất

## Mục tiêu

Gói v21 có 154 `fact_vi` do nhiều phiên soạn. HUB đếm sơ bộ: `sinh` 71 lần nhưng `sanh` 3 lần trong `fact_vi` (+1/1 trong
`chu_giai_vi`); 5 dòng `fact_vi` có dấu `…` (sn35.28#3, dc8#3, dc10#2, mn63#1, dn22#2) — có thể đúng vì câu Pali cũng lược,
nhưng thẻ học cho trẻ đọc lên có thể khó nghe. Phiếu này lập **báo cáo nhất quán** và **đề xuất** từng chỗ, để Thầy duyệt.
**Không sửa dữ liệu.**

## Việc

1. Đọc D29, D36, D38, D39 (giữ “tỳ-khưu”), D40 trong `docs/DECISIONS_v2.1.md`.
2. Viết `tool/kiem_nhat_quan.py` (chỉ đọc): quét `fact_vi`, `chu_giai_vi`, `name_vi` trong `assets/data/*.json`, đếm biến thể
   theo một bảng cặp có thể mở rộng (ít nhất: sinh/sanh, Niết-bàn/Niết bàn, tỳ-khưu/tỷ-kheo/tỳ kheo, Như Lai/Như-lai,
   Đức Phật/đức Phật, Thế Tôn/Thế-Tôn, sa-môn/Sa-môn, bà-la-môn/Bà-la-môn, dấu `…`, `...`, ngoặc kép “ ” lẫn " ").
   Kèm `tool/test_kiem_nhat_quan.py`.
3. Báo cáo `docs/review/nhat_quan/CONTENT-029-NHAT-QUAN-VI.md`:
   - bảng đếm từng cặp, dạng nào đa số;
   - từng chỗ lệch: `bit#level · trường · chữ hiện tại → đề xuất · lý do`;
   - riêng 5 dòng có `…`: mở câu Pali (`fact_pali`, đối chiếu CST nếu cần) và đề xuất **GIỮ** (khớp chỗ lược của Pali) hoặc
     một câu thay **không có `…`** mà vẫn chỉ nói điều Pali trích nói (D36), không thêm ý từ phần bị lược;
   - ghi rõ chỗ nào là **sửa cơ học** (chính tả, giữ `qa_status` theo D38) và chỗ nào **đổi ý** (phải chấm lại, D32).
4. **Chừa** 3 dòng đang chấm vòng 7 (mn2#2, mn7#1, dc11#3): chỉ ghi nhận, đề xuất sau khi hết vòng (D38).

## File được chạm

`tool/kiem_nhat_quan.py`, `tool/test_kiem_nhat_quan.py`, `docs/review/nhat_quan/CONTENT-029-NHAT-QUAN-VI.md` (mới).
**Không** sửa `assets/data/**`, CSV review, audio.

## Nghiệm thu

1. Test xanh; một lệnh chạy lại được báo cáo (ghi trong PR).
2. PR ghi tổng số chỗ lệch, số đề xuất cơ học / đổi ý. CI `Web preview build` xanh (ghi số run).
