#!/usr/bin/env python3
"""Sinh media-manifest.json cho bản web (WEB-003-MEDIA-CACHE).

Đọc file media trong thư mục build (sau `flutter build web`), ghi ra
`<build>/media-manifest.json` dạng `{đường_dẫn: sha256[0:16]}` cho từng
`assets/assets/audio/*.mp3` và `assets/assets/bits/*.webp`.

Service worker dùng bản này để chỉ tải lại file đã đổi nội dung và xoá file
đã bỏ khỏi manifest, thay vì xoá toàn bộ ~42 MB mỗi lần đăng bản mới.

Cách dùng (chạy SAU khi build web, trước khi serve/upload):

    python3 tool/media_manifest.py build/web
"""
import argparse
import hashlib
import json
import sys
from pathlib import Path

PATTERNS = ('assets/assets/audio/*.mp3', 'assets/assets/bits/*.webp')
MANIFEST_NAME = 'media-manifest.json'
CHUNK = 1 << 20  # 1 MiB


def sha256_prefix(path):
    digest = hashlib.sha256()
    with path.open('rb') as handle:
        for chunk in iter(lambda: handle.read(CHUNK), b''):
            digest.update(chunk)
    return digest.hexdigest()[:16]


def build_manifest(root):
    entries = {}
    for pattern in PATTERNS:
        for file in sorted(root.glob(pattern)):
            entries[file.relative_to(root).as_posix()] = sha256_prefix(file)
    return entries


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument('build_dir', nargs='?', default='build/web',
                        help='thư mục web đã build (mặc định: build/web)')
    args = parser.parse_args(argv)

    root = Path(args.build_dir)
    if not root.is_dir():
        print(f'lỗi: không thấy thư mục build {root}', file=sys.stderr)
        return 1
    entries = build_manifest(root)
    if not any(key.endswith('.mp3') for key in entries):
        print(f'lỗi: không tìm thấy MP3 nào dưới {root}/assets/assets/audio '
              '(chạy sau flutter build web?)', file=sys.stderr)
        return 1

    output = root / MANIFEST_NAME
    output.write_text(
        json.dumps(entries, ensure_ascii=False, indent=1, sort_keys=True) + '\n',
        encoding='utf-8')
    print(f'media-manifest: {len(entries)} file → {output}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
