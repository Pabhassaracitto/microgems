# Kết luận Hội đồng AI — CONTENT-014-HOIDONG-V3A

Cột: ai_1
Nhóm: A, B, C, D
Mô hình: không hiển thị
Nguồn đối chiếu Pali: VipassanaTech/tipitaka-xml, `romn/` — đã mở s0102m, s0103m, s0201m, s0202m, s0304m, s0305m, s0402m2, s0404m1, s0404m3, s0404m4, s0501m, s0505m, s0511m; đối chiếu máy bằng `python3 tool/kiem_trich_dan.py --khong-ghi`, rồi tự kiểm lại từng đoạn sau khi chuẩn hoá sandhi `’ti`/`’nti` và tự đo số ký tự bị lược tại mỗi dấu `…`.

snp2.4#10: ĐẠT
sn56.11#3: ĐẠT
sn35.28#1: ĐẠT
an3.65#2: ĐẠT
an10.60#3: ĐẠT
dn16#1: ĐẠT
dn22#3: ĐẠT
dn31#3: ĐẠT
mn2#3: ĐẠT
mn7#3: ĐẠT
mn21#3: SỬA: `tatrāpi` = “ở đó cũng vậy” (nối với trường hợp bị mắng và trường hợp nạn cướp ngay trước đoạn trích), không phải “trong mọi trường hợp”; câu hiện tại mở rộng phạm vi quá bản Pali (D36 §1). Câu thay: “Ngay trong trường hợp ấy, này các tỳ-khưu, hãy học tập như sau: …” — phần còn lại của `fact_vi` giữ nguyên.
mn26#3: ĐẠT
mn86#2: ĐẠT
dc2#3: ĐẠT
dc3#1: ĐẠT
dc4#3: ĐẠT
dc6#2: ĐẠT
dc6#3: ĐẠT
dc11#3: ĐẠT
dc12#1: ĐẠT
dc13#2: ĐẠT
dc14#1: ĐẠT

## Ghi chú chung

1. **Pali khớp CST, không có lỗi chép.** 22/22 `fact_pali` tìm thấy nguyên văn, đúng thứ tự, trong file CST của bài kinh được trích. Bốn dòng mà máy kiểm báo lệch — `snp2.4#10`, `an3.65#2`, `mn7#3`, `mn86#2` — chỉ khác ở chỗ CST viết dính `…’ti`/`…’nti` còn dữ liệu tách thành `…"ti`; khi tách sandhi ra thì khớp 271/272, 385/385, 181/181, 126/126 ký tự. Đúng như nhận định sơ bộ của HUB trong phiếu `CONTENT-016`: đây là máy báo nhầm, **không** phải lỗi chép; sửa máy kiểm là đủ, không cần đổi `fact_pali`.
2. **Dấu `…` trong 22 dòng đều là lược thật**, trừ `dn16#1`, `dn31#3`, `mn2#3`, `dc11#3`: ở bốn dòng này mỗi `…` chỉ nối hai câu liền nhau trong cùng một đoạn (0–1 ký tự ở giữa), không lược chữ nào. Không sai nghĩa, nhưng nên thống nhất quy ước: `…` chỉ để đánh dấu chỗ lược trong nguyên văn, ngắt câu thì dùng dấu câu. Đề nghị HUB gom vào việc định dạng sau vòng 3; tương tự, 10 dòng ngoài danh sách vòng 3 (`dn1#3`, `dn2#2`, `dn2#3`, `dn13#3`, `dn27#3`, `dc7#3`) cũng vậy.
3. **Số kinh đối chiếu từ chính file CST, tất cả đúng.** AN 3.65 = CST đoạn [66] nhưng số SC là 3.65 (đúng D36 §2); AN 3.136 = CST [137] nhưng số SC là 3.136; AN 8.39, AN 8.41, AN 10.60, SN 35.28, SN 56.11, SN 56.31, SN 46.14, SN 46.55, DN 16/22/31, MN 2/7/21/26/86 đều khớp vị trí sutta trong bản CST và hệ SuttaCentral. `dc14#1` đúng: Bv chương 2, kệ 116, 161, 165 (CST) — đã mở `s0511m`, đủ mười ba-la-mật đúng thứ tự dữ liệu.
4. **`snp2.4#10` — dữ liệu cho việc định dạng (D38/`CONTENT-016`), không chấm SỬA.** Ba kệ gộp là kệ 11–13 của Khp 5, tương ứng kệ 270–272 trong cách CST đánh số liên tục cho toàn bộ Sutta Nipāta (file `s0505m`); còn trong Khp (file `s0501m`) thì đánh số 11, 12, 13. Khi thêm nhãn `(CST)` nên ghi `Khuddakapāṭha 5, kệ 11–13 (CST)`. Cuối kệ 13 CST viết `maṅgalamuttama’’nti` (sandhi `iti`), `fact_pali` ghi `maṅgalamuttamaṃ` — cùng nghĩa, không cần sửa dữ liệu.
5. **`mn26#3` (điểm còn mở):** chấp nhận `pamuñcantu saddhaṃ` → “hãy khởi lòng tin”. Pali là mệnh lệnh “hãy phát/khởi”; các cách hiểu mạnh hơn (“buông xả niềm tin cũ”) không có căn cứ chắc trong CST, nên bản trung tính hiện tại là lựa chọn an toàn (D18). `dc14#1` mở đầu bằng “những pháp làm nên một vị Phật” — ý này nằm ở kệ 115 (`buddhakare dhamme`), ngay trước đoạn trích, và tương ứng `ye dhammā bodhipācanā` trong kệ 165 của đoạn trích; coi là câu dẫn nhập hợp lệ, không bắt lỗi thêm ý. Nếu PO muốn siết D36 §1 thì đổi thành “các pháp làm chín muồi giác ngộ”.
6. **Chú giải:** `dc6#2`, `dc6#3` ghi “Chú giải, cần dẫn cụ thể”, `dc13#2` ghi rõ “Truyền thống tụng hộ trì Theravāda; không thấy trong SN 46.14”, `dc3#1` liệt kê đúng tám chi (chi thứ 7 gộp múa hát–nhạc–trình diễn với vòng hoa–hương–phấn sáp y như kinh), `dc12#1` nói đúng bốn triền cái còn lại lặp cùng khuôn trong SN 46.55. Không có chú giải nào bịa nguồn (D36 §3).
7. **Không đọc** file Hội đồng nào khác và không đọc cột `ai_*`/`po_xac_nhan` trước khi chấm; mọi kết luận trên là chấm độc lập từ `fact_pali`/`fact_vi`/CSV, `assets/data/**` (chú giải) và bản CST tải qua `gh api`.
