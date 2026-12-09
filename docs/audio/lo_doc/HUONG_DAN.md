# Đọc audio bằng phần mềm/giọng khác (ví dụ giọng sách nói đã có sẵn)

> Tự sinh bằng `python3 tool/audio_kit.py xuat-lo`. Chạy lại lệnh này nếu câu chữ thay đổi.

1. Mỗi file `lo_XX.txt` là **một lần đọc**. `lo_01` là 49 tên kinh; `lo_02` đến `lo_27` là 154 câu sự thật. Mỗi lô khoảng 1.400 ký tự.
2. Dán **nguyên văn** cả lô vào phần mềm đọc, giữ dòng trống giữa các câu. Đừng thêm, bớt hay đổi thứ tự câu.
   Tên riêng Pali đã được viết sẵn theo cách đọc Việt (ví dụ “A-nan-đa”).
3. Lưu audio **đúng tên lô**: `lo_01.mp3`, `lo_02.mp3`… (mp3, wav, m4a đều được). Tốc độ đọc bình thường, không chèn nhạc nền.
4. Gửi các file audio cho con (đính kèm trong khung chat). Con chạy:
   ```bash
   python3 tool/audio_kit.py nhap-lo <thư_mục_audio> --voice "Tên giọng"
   ```
   Công cụ tự cắt từng câu (căn theo dấu câu), cắt lặng, chuẩn hóa âm lượng, chuyển sang MP3 44,1 kHz · mono · 128 kbps và ghi vào `assets/audio/`.
   Lô nào cắt không chắc chắn thì công cụ không ghi file, và con sẽ báo lại để đọc lại riêng lô đó.

Danh sách câu của từng lô (kèm mã băm câu chữ) nằm trong `lo_doc.json`.
