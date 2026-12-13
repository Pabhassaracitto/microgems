#!/usr/bin/env python3
"""Test cổng audio `python3 tool/audio_kit.py status --kiem` — TEST-003.

Chạy: python3 tool/test_audio_kiem.py

Test **thử phá** (D35) trên một repo tạm dựng trong thư mục tạm, không đụng
`assets/data/**` hay `assets/audio/**` thật:

  1. Sạch: mọi clip đã thu, sha khớp chữ              → thoát 0, không đỏ.
  2. Đổi một chữ `fact_vi` (audio chưa làm lại)       → thoát 1 (clip cũ).
  3. Xoá một file mp3 đã thu                          → thoát 1 (mất file).
  4. Chưa thu clip Pali (đúng trạng thái hiện tại)    → vẫn 0: chưa thu ≠ cũ.
  5. Loại đã thu một phần mà còn thiếu clip           → thoát 1 (thiếu sót).
  6. File mp3 lạ không thuộc kịch bản                 → thoát 1.
  7. `status` không cờ `--kiem`                       → vẫn in bảng, thoát 0.

Chỉ thư viện chuẩn; không cần ffmpeg (test không mã hoá gì).
"""
from __future__ import annotations

import contextlib
import io
import json
import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import audio_kit as ak  # noqa: E402

BITS = [
    {
        "id": "mn1",
        "name_vi": "Pháp môn căn bản",
        "name_pali": "Mūlapariyāyasutta",
        "intelligence_programs": [
            {"level": 1, "fact_vi": "Đức Phật giảng về các pháp.",
             "fact_pali": "Sabbadhammamūlapariññā."},
        ],
    },
    {
        "id": "mn2",
        "name_vi": "Gạn lọc tâm",
        "name_pali": "Sabbāsavasutta",
        "intelligence_programs": [
            {"level": 1, "fact_vi": "Có ba pháp gạn lọc.",
             "fact_pali": "Tayo āsavā."},
        ],
    },
]


def dung_repo(goc: Path) -> None:
    """Dựng repo tạm: 2 Bit, index, audio + docs/audio."""
    (goc / "assets" / "data").mkdir(parents=True)
    (goc / "assets" / "audio").mkdir(parents=True)
    (goc / "docs" / "audio").mkdir(parents=True)
    for b in BITS:
        (goc / "assets" / "data" / f"{b['id']}.json").write_text(
            json.dumps(b, ensure_ascii=False), "utf-8")
    (goc / "assets" / "data" / "index.json").write_text(
        json.dumps({"version": 1,
                    "bits": [f"assets/data/{b['id']}.json" for b in BITS]}), "utf-8")


def tro_sang(goc: Path) -> None:
    """Cho audio_kit đọc/ghi trong repo tạm thay vì repo thật."""
    ak.ROOT = goc
    ak.DATA = goc / "assets" / "data"
    ak.AUDIO = goc / "assets" / "audio"
    ak.DOCS = goc / "docs" / "audio"
    ak.MANIFEST = ak.DOCS / "audio_manifest.json"
    ak.LEXICON = ak.DOCS / "phat_am.json"


def thu_du(goc: Path, kinds: tuple[str, ...]) -> None:
    """Giả lập đã thu: ghi mp3 rỗng + manifest đúng sha cho các loại trong `kinds`."""
    man = ak.load_manifest()
    for c in ak.clips():
        if c["kind"] not in kinds:
            continue
        ak.clip_path(c["clip_id"]).write_bytes(b"ID3")
        man[c["clip_id"]] = {"sha": c["sha"], "kind": c["kind"],
                             "source": "test", "voice": "test"}
    ak.save_manifest(man)


def chay_kiem() -> tuple[int, str]:
    """Chạy cổng như CI, bắt cả mã thoát lẫn chữ in ra."""
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf):
        code = ak.cmd_status(kiem=True)
    return code, buf.getvalue()


def main() -> int:
    goc_that = ak.ROOT
    with tempfile.TemporaryDirectory() as d:
        goc = Path(d)
        dung_repo(goc)
        tro_sang(goc)
        try:
            # 1. Sạch — thu hết clip Việt, Pali để chưa thu (đúng hiện trạng).
            thu_du(goc, ("name_vi", "fact_vi"))
            code, out = chay_kiem()
            assert code == 0, f"1. sạch phải thoát 0, nhận {code}\n{out}"
            assert "khớp câu chữ" in out, out

            # 2. Đổi một chữ fact_vi → audio cũ.
            p = goc / "assets" / "data" / "mn1.json"
            bit = json.loads(p.read_text("utf-8"))
            goc_chu = bit["intelligence_programs"][0]["fact_vi"]
            bit["intelligence_programs"][0]["fact_vi"] = "Đức Phật giảng về các pháp môn."
            p.write_text(json.dumps(bit, ensure_ascii=False), "utf-8")
            code, out = chay_kiem()
            assert code == 1, f"2. đổi chữ phải thoát 1, nhận {code}\n{out}"
            assert "mn1_l1_vi" in out and "CŨ" in out, out

            # 3. Trả lại chữ cũ, rồi xoá 1 file mp3 đã thu → mất file.
            bit["intelligence_programs"][0]["fact_vi"] = goc_chu
            p.write_text(json.dumps(bit, ensure_ascii=False), "utf-8")
            ak.clip_path("mn1_name_vi").unlink()
            code, out = chay_kiem()
            assert code == 1, f"3. mất file phải thoát 1, nhận {code}\n{out}"
            assert "mn1_name_vi" in out and "MẤT" in out, out

            # 4. Thu lại file đó; Pali vẫn chưa thu → KHÔNG đỏ (chưa thu ≠ cũ).
            thu_du(goc, ("name_vi", "fact_vi"))
            code, out = chay_kiem()
            assert code == 0, f"4. chưa thu clip Pali không được đỏ, nhận {code}\n{out}"

            # 5. Loại fact_vi đã thu một phần mà còn thiếu clip → thiếu sót.
            man = ak.load_manifest()
            del man["mn2_l1_vi"]
            ak.save_manifest(man)
            ak.clip_path("mn2_l1_vi").unlink()
            code, out = chay_kiem()
            assert code == 1, f"5. thiếu sót phải thoát 1, nhận {code}\n{out}"
            assert "mn2_l1_vi" in out and "THIẾU" in out, out
            thu_du(goc, ("name_vi", "fact_vi"))

            # 6. File mp3 lạ.
            (goc / "assets" / "audio" / "la.mat_na.mp3").write_bytes(b"ID3")
            code, out = chay_kiem()
            assert code == 1, f"6. file lạ phải thoát 1, nhận {code}\n{out}"
            assert "la.mat_na" in out, out
            (goc / "assets" / "audio" / "la.mat_na.mp3").unlink()

            # 7. Không cờ --kiem: hành vi cũ, thoát 0 dù có clip cũ.
            bit["intelligence_programs"][0]["fact_vi"] = "Chữ đã đổi."
            p.write_text(json.dumps(bit, ensure_ascii=False), "utf-8")
            code, _ = chay_kiem()
            assert code == 1, "7a. --kiem vẫn phải đỏ"
            buf = io.StringIO()
            with contextlib.redirect_stdout(buf):
                code = ak.cmd_status()
            assert code == 0, "7b. không --kiem phải thoát 0 như cũ"
            assert "Sự thật — Việt" in buf.getvalue(), "7c. bảng status mất cột"
        finally:
            tro_sang(goc_that)
    print("test_audio_kiem: XANH (6 ca thử phá + 1 ca giữ hành vi cũ)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
