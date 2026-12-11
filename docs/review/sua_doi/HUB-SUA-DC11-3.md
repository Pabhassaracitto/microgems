# HUB — dc11#3 theo quyết định PO (2026-12-11)

**Trạng thái:** **ĐÃ ÁP** vào `assets/data/dc11.json` (index v17). Vòng 4 đã gộp xong trước đó:
#39 (THƯ-17) và #40 (THƯ-18) chấm bản cũ, đạt 154/154. dc11#3 quay về `self_checked` (D32) và sang
**vòng 5** (THƯ-19/20, `vong5_danh_sach.txt`). Máy kiểm: 154/154 KHỚP.

## Quyết định PO

Thầy (2026-12-11): *“đảm bảo pali đúng, khớp về nội dung pali trong kinh điển gốc. Dựa vào nghĩa, đảm bảo chính xác.”*

## Nguồn Pali

Chaṭṭha Saṅgāyana Tipiṭaka (VRI). AN 3.65 Kesamuttisutta, đoạn [66], file `romn/s0402m2.mul.xml` trong
`VipassanaTech/tipitaka-xml`. Lấy bản chính, bỏ dị bản trong ngoặc `(sī.)`, `(syā. kaṃ.)`…

## Bản cũ có 4 chỗ chưa chính xác

1. **“Người ấy” không có chủ ngữ.** `Tassa` (“đối với vị ấy”) chỉ câu ngay trước trong kinh: *Sa kho so, kālāmā,
   ariyasāvako evaṃ averacitto evaṃ abyāpajjhacitto evaṃ asaṃkiliṭṭhacitto evaṃ visuddhacitto.* Đây là vị Thánh
   đệ tử vừa tu bốn tâm từ, bi, hỷ, xả ở đoạn trước. Câu này nối bốn điều an ủi với Tứ Vô Lượng Tâm, nên nó
   giải đáp luôn câu hỏi về phạm vi mà #36 (THƯ-15) nêu. HUB đưa câu này vào `fact_pali`.
2. **Nói “bốn điều” nhưng chỉ trích hai.** HUB trích đủ cả bốn (`paṭhamo` … `catuttho assāso`).
3. **Dấu “…” thừa.** Trong CST hai đoạn ấy đứng liền nhau, không có chữ nào bị lược. HUB bỏ “…” và giữ dấu
   mở ngoặc `‘` trước `Sace` như nguyên bản.
4. **Nghĩa tiếng Việt.**
   - `upapajjissāmī’ti` là lời vị ấy tự nhủ (“ta sẽ sinh”), không phải lời khẳng định. HUB đặt cả bốn điều
     trong ngoặc kép.
   - `averaṃ abyāpajjhaṃ anīghaṃ sukhiṃ` có bốn từ. Bản cũ thiếu `abyāpajjhaṃ` (không sân hại), và dịch
     `anīghaṃ` là “không khổ”. HUB sửa thành: không oán, không sân hại, không phiền não, an vui.

## Bản mới

**fact_pali** (866 ký tự; máy kiểm `kiem_trich_dan.py` cho kết quả KHỚP, đã chạy thử trên bản sao):

> Sa kho so, kālāmā, ariyasāvako evaṃ averacitto evaṃ abyāpajjhacitto evaṃ asaṃkiliṭṭhacitto evaṃ visuddhacitto. Tassa diṭṭheva dhamme cattāro assāsā adhigatā honti. ‘Sace kho pana atthi paro loko, atthi sukatadukkaṭānaṃ kammānaṃ phalaṃ vipāko, athāhaṃ kāyassa bhedā paraṃ maraṇā sugatiṃ saggaṃ lokaṃ upapajjissāmī’ti, ayamassa paṭhamo assāso adhigato hoti. ‘Sace kho pana natthi paro loko, natthi sukatadukkaṭānaṃ kammānaṃ phalaṃ vipāko, athāhaṃ diṭṭheva dhamme averaṃ abyāpajjhaṃ anīghaṃ sukhiṃ attānaṃ pariharāmī’ti, ayamassa dutiyo assāso adhigato hoti. ‘Sace kho pana karoto karīyati pāpaṃ, na kho panāhaṃ kassaci pāpaṃ cetemi. Akarontaṃ kho pana maṃ pāpakammaṃ kuto dukkhaṃ phusissatī’ti, ayamassa tatiyo assāso adhigato hoti. ‘Sace kho pana karoto na karīyati pāpaṃ, athāhaṃ ubhayeneva visuddhaṃ attānaṃ samanupassāmī’ti, ayamassa catuttho assāso adhigato hoti.

**fact_vi** (bản 1 ở v17 → bản 2 ở v18 → **bản 3 ở v19 = nguyên văn bản dịch HT. Thích Minh Châu, Thầy duyệt**; xem `HUB-SUA-VONG5.md`). Bản 2:

> Vị Thánh đệ tử với tâm không hận thù, không sân hận, không uế nhiễm, thanh tịnh như vậy, ngay trong hiện tại được bốn sự an ủi. Thứ nhất: “Nếu có đời sau, nếu có quả dị thục của các nghiệp thiện ác, thì sau khi thân hoại mạng chung, ta sẽ sinh lên thiện thú, thiên giới.” Thứ hai: “Nếu không có đời sau, nếu không có quả dị thục của các nghiệp thiện ác, thì ngay trong hiện tại, ta vẫn giữ mình không hận thù, không sân hận, không phiền não, được an lạc.” Thứ ba: “Nếu kẻ làm ác phải chịu điều ác, mà ta không nghĩ điều ác đối với ai, thì khổ đau làm sao chạm đến ta, người không làm ác?” Thứ tư: “Nếu kẻ làm ác không phải chịu điều ác, thì ta vẫn thấy mình thanh tịnh cả hai phương diện.”

Các trường `citation` (`AN 3.65`) và `citation_full` (`Aṅguttara Nikāya 3.65 · Kesamuttisutta`) giữ nguyên.

## Ghi chú

- `fact_vi` là diễn ý theo D29, chưa đối chiếu bản dịch HT. Thích Minh Châu (đúng như `source_note` của Bit).
- Đây là dòng `fact_vi` dài nhất bộ dữ liệu (dài nhất trước đó là dn27#2, 487 ký tự). Không có giới hạn độ
  dài trong `content_validator`. Âm thanh của dòng này phải thu lại, gộp vào đợt thu sau vòng 4/5.
