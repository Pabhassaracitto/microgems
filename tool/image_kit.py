#!/usr/bin/env python3
"""Bộ công cụ ảnh Bit MicroGems (IMG-001-BIT-49 · Spec §1.2, task 0.4).

Quy ước file phẳng (giống D34 — Flutter không tự đóng gói thư mục con):
  assets/bits/<bit_id>.webp        ví dụ assets/bits/snp2.4.webp

Chuẩn kỹ thuật: WebP vuông 1024×1024, chất lượng ~80, **≤ 200 KB/ảnh**
(49 ảnh ≤ 10 MB — ngân sách do HUB chốt cho build web ≤ 120 MB).

Ảnh nguồn (PNG/JPG do AI tạo trên Arena) **không commit**; chỉ commit WebP đã
chuẩn hóa. Nguồn và prompt rút gọn ghi vào `assets/bits/CREDITS.md`.

Lệnh:
  python3 tool/image_kit.py status                  # đếm đủ/thiếu theo 49 Bit
  python3 tool/image_kit.py normalize <nguồn> <id>  # nguồn → assets/bits/<id>.webp
  python3 tool/image_kit.py normalize-dir <thư_mục> # chuẩn hóa cả lô (tên file = id)
  python3 tool/image_kit.py credits                 # in dòng CREDITS cho ảnh đã có

Pillow không có sẵn trong sandbox: tạo venv rồi cài
  python3 -m venv /tmp/iv && /tmp/iv/bin/pip install pillow
  /tmp/iv/bin/python tool/image_kit.py status
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / 'assets' / 'data'
BITS = ROOT / 'assets' / 'bits'
INDEX = DATA / 'index.json'

SIZE = 1024            # cạnh ảnh vuông
QUALITY = 80           # chất lượng WebP
MAX_BYTES = 200 * 1024  # trần mỗi ảnh
BUDGET_BYTES = 10 * 1024 * 1024  # trần cả thư mục (10 MB / 49 ảnh)


def bit_ids() -> list[str]:
    """Mã 49 Bit theo thứ tự index.json."""
    index = json.loads(INDEX.read_text(encoding='utf-8'))
    return [Path(p).stem for p in index['bits']]


def target(bit_id: str) -> Path:
    return BITS / f'{bit_id}.webp'


def _require_pil():
    try:
        from PIL import Image  # noqa: F401
    except ImportError:  # pragma: no cover - hướng dẫn cho người chạy
        sys.exit(
            'Thiếu Pillow. Tạo venv rồi cài:\n'
            '  python3 -m venv /tmp/iv && /tmp/iv/bin/pip install pillow\n'
            '  /tmp/iv/bin/python tool/image_kit.py ...'
        )
    from PIL import Image
    return Image


def _flatten_rgb(img):
    """Bỏ alpha: nền trắng, vì app hiện ảnh trên nền trắng (BoxFit.contain)."""
    from PIL import Image
    if img.mode in ('RGBA', 'LA', 'P'):
        img = img.convert('RGBA')
        canvas = Image.new('RGB', img.size, (255, 255, 255))
        canvas.paste(img, mask=img.split()[-1])
        return canvas
    return img.convert('RGB')


def _square(img, size: int = SIZE):
    """Cắt giữa thành vuông rồi thu về size×size (không bóp méo tỉ lệ)."""
    from PIL import Image
    w, h = img.size
    side = min(w, h)
    left, top = (w - side) // 2, (h - side) // 2
    img = img.crop((left, top, left + side, top + side))
    if img.size != (size, size):
        img = img.resize((size, size), Image.LANCZOS)
    return img


def normalize(src: Path, bit_id: str) -> Path:
    """Nguồn → assets/bits/<id>.webp, hạ chất lượng dần cho tới khi ≤ 200 KB."""
    Image = _require_pil()
    if bit_id not in bit_ids():
        raise SystemExit(f'"{bit_id}" không phải Bit có thật trong index.json')
    if not src.is_file():
        raise SystemExit(f'Không thấy ảnh nguồn: {src}')

    img = _square(_flatten_rgb(Image.open(src)))
    out = target(bit_id)
    out.parent.mkdir(parents=True, exist_ok=True)

    quality = QUALITY
    while True:
        img.save(out, 'WEBP', quality=quality, method=6)
        size = out.stat().st_size
        if size <= MAX_BYTES or quality <= 40:
            break
        quality -= 5
    if size > MAX_BYTES:
        raise SystemExit(f'{out.name}: {size / 1024:.0f} KB vẫn quá trần '
                         f'{MAX_BYTES / 1024:.0f} KB')
    print(f'{bit_id}: {out.relative_to(ROOT)} · {size / 1024:.0f} KB · q={quality}')
    return out


def normalize_dir(folder: Path) -> None:
    """Chuẩn hóa cả lô: mỗi file ảnh có tên = mã Bit (mọi đuôi ảnh)."""
    exts = {'.png', '.jpg', '.jpeg', '.webp'}
    files = [p for p in sorted(folder.iterdir()) if p.suffix.lower() in exts]
    if not files:
        raise SystemExit(f'Không có ảnh trong {folder}')
    for p in files:
        normalize(p, p.stem)


def status() -> int:
    ids = bit_ids()
    have = [b for b in ids if target(b).is_file()]
    missing = [b for b in ids if b not in have]
    total = sum(target(b).stat().st_size for b in have)
    print(f'Ảnh Bit: {len(have)}/{len(ids)}')
    print(f'Dung lượng assets/bits: {total / 1024 / 1024:.2f} MB / '
          f'{BUDGET_BYTES / 1024 / 1024:.0f} MB')
    over = [b for b in have if target(b).stat().st_size > MAX_BYTES]
    if over:
        print('Quá trần 200 KB: ' + ', '.join(over))
    if missing:
        print(f'Còn thiếu ({len(missing)}): ' + ', '.join(missing))
    ok = not missing and not over and total <= BUDGET_BYTES
    print('KẾT LUẬN: ' + ('ĐỦ' if ok else 'CHƯA ĐỦ'))
    return 0 if ok else 1


def credits() -> int:
    """In khối CREDITS cho những ảnh đã có (dán vào assets/bits/CREDITS.md)."""
    have = [b for b in bit_ids() if target(b).is_file()]
    for b in have:
        print(f'| `{b}` | {target(b).stat().st_size / 1024:.0f} KB |')
    return 0


def main(argv: list[str]) -> int:
    if len(argv) < 2:
        print(__doc__)
        return 2
    cmd = argv[1]
    if cmd == 'status':
        return status()
    if cmd == 'credits':
        return credits()
    if cmd == 'normalize' and len(argv) == 4:
        normalize(Path(argv[2]), argv[3])
        return 0
    if cmd == 'normalize-dir' and len(argv) == 3:
        normalize_dir(Path(argv[2]))
        return 0
    print(__doc__)
    return 2


if __name__ == '__main__':
    sys.exit(main(sys.argv))
