#!/usr/bin/env python3
"""Đo byte thật (MB thập phân), không cộng trùng assets với build/web."""
import argparse
import os
from pathlib import Path

MB = 1_000_000
GROUPS = ('audio', 'bits', 'data', 'fonts')
AUDIO_TARGET = 203
IMAGE_TARGET = 49
AUDIO_EXTENSIONS = {'.mp3', '.m4a', '.ogg', '.wav', '.aac', '.flac'}
IMAGE_EXTENSIONS = {'.png', '.jpg', '.jpeg', '.webp', '.avif'}


def files_under(path):
    return sorted(p for p in path.rglob('*') if p.is_file() and not p.is_symlink())


def size(path):
    return sum(p.stat().st_size for p in files_under(path))


def projection(path, extensions, target):
    files = [p for p in files_under(path) if p.suffix.lower() in extensions]
    total = sum(p.stat().st_size for p in files)
    return (len(files), total / len(files) if files else None,
            max(0, target - len(files)) * total / len(files) if files else None)


def report(root):
    groups = {group: size(root / 'assets' / group) for group in GROUPS}
    # Bao gồm cả các nhóm ngoài bảng (vd. lottie) vào tổng assets.
    assets_total = size(root / 'assets')
    web = root / 'build' / 'web'
    web_total = size(web) if web.is_dir() else None
    lines = [
        '## WEB-001-OFFLINE-SIZE — Dung lượng', '',
        'MB = 1.000.000 byte; kích thước chưa nén, không phải dung lượng truyền gzip.', '',
        '| Nhóm | Số file | Byte | MB |', '|---|---:|---:|---:|',
    ]
    for group, total in groups.items():
        lines.append(f'| assets/{group} | {len(files_under(root / "assets" / group))} | {total} | {total / MB:.3f} |')
    lines.append(f'| Tổng assets (kể cả nhóm khác) | — | {assets_total} | {assets_total / MB:.3f} |')
    if web_total is not None:
        lines.append(f'| build/web (đã gồm assets) | {len(files_under(web))} | {web_total} | {web_total / MB:.3f} |')
    lines += ['', '### Ngưỡng hiện tại', '']
    exceeded = []
    if web_total is None:
        lines.append('- Offline 150 MB: **chưa kết luận**, mới đo assets, chưa có runtime sau build.')
        lines.append('- Web 120 MB: **chưa đo** (không có build/web).')
    else:
        for label, limit in [('Offline đầy đủ (cận trên bằng gói web)', 150), ('Web', 120)]:
            ok = web_total <= limit * MB
            lines.append(f'- {label}: {web_total / MB:.3f}/{limit} MB — **{"ĐẠT" if ok else "VƯỢT"}**; còn {(limit * MB - web_total) / MB:.3f} MB.')
            if not ok:
                exceeded.append(f'{label} vượt {limit} MB')
        lines.append('- Dải web 80–120 MB trong Spec: 80 MB không phải mức tối thiểu bắt buộc.')
    lines += ['', '### Dự phóng 203 clip / 49 ảnh', '',
              '| Loại | Hiện có / mục tiêu | Trung bình MB/file | Phần tăng MB |',
              '|---|---:|---:|---:|']
    deltas = []
    unknown = []
    for label, group, extensions, target in [
        ('Audio', 'audio', AUDIO_EXTENSIONS, AUDIO_TARGET),
        ('Ảnh', 'bits', IMAGE_EXTENSIONS, IMAGE_TARGET),
    ]:
        count, average, extra = projection(root / 'assets' / group, extensions, target)
        if average is None:
            lines.append(f'| {label} | {count}/{target} | chưa có mẫu | chưa tính được |')
            unknown.append(label)
        else:
            lines.append(f'| {label} | {count}/{target} | {average / MB:.3f} | {extra / MB:.3f} |')
            deltas.append(extra)
    base = web_total if web_total is not None else assets_total
    projected = base + sum(deltas)
    lines += ['', f'- {"Gói web" if web_total is not None else "Assets (chưa gồm runtime)"} sau phần tăng tính được: **{projected / MB:.3f} MB**.']
    if unknown:
        lines.append(f'- **Chưa thể kết luận dự phóng đầy đủ**: thiếu mẫu {", ".join(unknown)}; không coi 0 ảnh là ảnh có kích thước 0.')
    if web_total is not None:
        for limit in (120, 150):
            lines.append(f'- Ngân sách còn lại dưới ngưỡng {limit} MB sau phần tăng đã biết: {(limit * MB - projected) / MB:.3f} MB.')
        if 'Ảnh' in unknown:
            allowance = (120 * MB - projected) / IMAGE_TARGET
            lines.append(f'- Để còn trong ngưỡng web 120 MB: 49 ảnh trung bình tối đa {allowance / MB:.3f} MB/ảnh (giữ nguyên runtime và dữ liệu).')
    lines += ['- Dự phóng tuyến tính theo file media thực; không tính file giữ chỗ/giấy phép vào số mẫu. Giữ nguyên runtime/data/fonts; không phải số đo D27.',
              '- Đây là ngân sách gói đầy đủ, không phải lượng cache ban đầu. Audio/ảnh chưa mở sẽ chưa có offline; quota trình duyệt và dữ liệu người dùng không nằm trong số đo.', '']
    return '\n'.join(lines), exceeded


def annotation(text):
    return text.replace('%', '%25').replace('\r', '%0D').replace('\n', '%0A')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument('--github', action='store_true', help='Ghi annotation và Step Summary')
    args = parser.parse_args()
    markdown, exceeded = report(args.root)
    print(markdown)
    if args.github:
        summary = os.environ.get('GITHUB_STEP_SUMMARY')
        if summary:
            with open(summary, 'a', encoding='utf-8') as stream:
                stream.write(markdown + '\n')
        print('::notice title=Dung lượng MicroGems::' + annotation(markdown))
        for error in exceeded:
            print('::error title=Vượt ngân sách::' + annotation(error))
    return 1 if exceeded else 0


if __name__ == '__main__':
    raise SystemExit(main())
