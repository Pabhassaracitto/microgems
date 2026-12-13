#!/usr/bin/env python3
"""Bộ công cụ audio MicroGems (D25 · D34).

Quy ước file (thư mục phẳng, vì Flutter không đọc thư mục con của assets/audio/):
  assets/audio/<bit>_name_vi.mp3   tên Bit — tiếng Việt   (giọng AI, D34)
  assets/audio/<bit>_name_pi.mp3   tên Bit — Pali         (giọng người, D25)
  assets/audio/<bit>_l<N>_vi.mp3   sự thật Level N — Việt (giọng AI, D34)
  assets/audio/<bit>_l1_pi.mp3     câu Pali Level 1       (giọng người, D25)

Chuẩn kỹ thuật (Spec 2.5): 44.1 kHz · mono · MP3 128 kbps; chuẩn hóa âm lượng
-16 LUFS, cắt lặng đầu/cuối, đệm 120 ms đầu + 150 ms cuối.

Mỗi clip đã làm được ghi vào docs/audio/audio_manifest.json kèm mã băm của câu
chữ lúc thu. Khi Hội đồng sửa câu chữ, `status` báo clip đó là "cũ" (stale) để
làm lại — chỉ những clip bị sửa, không phải làm lại cả bộ.

Lệnh:
  python3 tool/audio_kit.py script                 # xuất kịch bản docs/audio/kich_ban_audio.csv
  python3 tool/audio_kit.py status                 # đếm đủ / thiếu / cũ theo loại
  python3 tool/audio_kit.py status --kiem          # cổng CI: mã thoát 1 nếu có clip cũ
                                                   # hoặc file đã thu bị mất (TEST-003)
  python3 tool/audio_kit.py batches <kind> [max]   # chia lô văn bản để đọc (JSON)
  python3 tool/audio_kit.py master <in> <clip_id> [--source S] [--voice V]
  python3 tool/audio_kit.py split <in> <clip_id,...> [--source S] [--voice V]
  python3 tool/audio_kit.py pali-kit               # kịch bản thu âm Pali cho người đọc
  python3 tool/audio_kit.py xuat-lo [kind...] [--max 1400]   # lô .txt cho phần mềm đọc khác
  python3 tool/audio_kit.py nhap-lo [thư_mục_audio] --voice "Tên giọng"  # cắt lo_XX.* thành clip
"""
from __future__ import annotations

import csv
import hashlib
import json
import math
import os
import re
import shutil
import subprocess
import sys
import tempfile
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / 'assets' / 'data'
AUDIO = ROOT / 'assets' / 'audio'
DOCS = ROOT / 'docs' / 'audio'
MANIFEST = DOCS / 'audio_manifest.json'
LEXICON = DOCS / 'phat_am.json'

KINDS = ('name_vi', 'fact_vi', 'name_pi', 'fact_pi')
KIND_LABEL = {
    'name_vi': 'Tên Bit — Việt',
    'fact_vi': 'Sự thật — Việt',
    'name_pi': 'Tên Bit — Pali',
    'fact_pi': 'Câu Pali Level 1',
}
# D25: bắt buộc trước launch; fact_vi là phần thêm của D34 (không chặn launch).
REQUIRED = {'name_vi', 'name_pi', 'fact_pi'}


# ---------------------------------------------------------------- dữ liệu
def nfc(s: str) -> str:
    return unicodedata.normalize('NFC', s)


def load_bits():
    idx = json.loads((DATA / 'index.json').read_text('utf-8'))
    for rel in idx['bits']:
        yield json.loads((ROOT / rel).read_text('utf-8'))


def load_lexicon() -> dict[str, str]:
    if not LEXICON.exists():
        return {}
    data = json.loads(LEXICON.read_text('utf-8'))
    return {nfc(k): nfc(v) for k, v in data.get('vi', {}).items()}


def spoken_vi(text: str, lex: dict[str, str]) -> str:
    """Câu để giọng Việt đọc: thay tên riêng Pali bằng cách đọc Việt hóa,
    bỏ ngoặc kép kiểu chữ, đảm bảo có dấu câu cuối để có quãng nghỉ."""
    s = nfc(text)
    for k in sorted(lex, key=len, reverse=True):
        s = re.sub(rf'(?<![\wÀ-ỹ]){re.escape(k)}(?![\wÀ-ỹ])', lex[k], s)
    s = s.replace('“', '').replace('”', '').replace('"', '')
    s = s.replace('‘', '').replace('’', '')
    s = re.sub(r'\s+', ' ', s).strip()
    if s and s[-1] not in '.!?…':
        s += '.'
    return s


def sha(text: str) -> str:
    return hashlib.sha1(nfc(text).encode('utf-8')).hexdigest()[:10]


def clip_path(clip_id: str) -> Path:
    return AUDIO / f'{clip_id}.mp3'


def clips():
    """Toàn bộ clip theo D25 + D34, theo thứ tự trong index.json."""
    lex = load_lexicon()
    out = []
    for b in load_bits():
        bid = b['id']
        name_vi = b['name_vi']
        out.append(dict(clip_id=f'{bid}_name_vi', bit_id=bid, kind='name_vi',
                        level=0, text=name_vi, spoken=spoken_vi(name_vi, lex)))
        out.append(dict(clip_id=f'{bid}_name_pi', bit_id=bid, kind='name_pi',
                        level=0, text=b['name_pali'], spoken=b['name_pali']))
        for ip in sorted(b['intelligence_programs'], key=lambda x: x['level']):
            lv = ip['level']
            out.append(dict(clip_id=f'{bid}_l{lv}_vi', bit_id=bid, kind='fact_vi',
                            level=lv, text=ip['fact_vi'],
                            spoken=spoken_vi(ip['fact_vi'], lex)))
            if lv == 1 and ip.get('fact_pali'):
                out.append(dict(clip_id=f'{bid}_l1_pi', bit_id=bid, kind='fact_pi',
                                level=1, text=ip['fact_pali'],
                                spoken=ip['fact_pali']))
    for c in out:
        c['sha'] = sha(c['text'])
        c['path'] = str(clip_path(c['clip_id']).relative_to(ROOT))
    return out


def load_manifest() -> dict:
    if MANIFEST.exists():
        return json.loads(MANIFEST.read_text('utf-8'))
    return {}


def save_manifest(m: dict) -> None:
    DOCS.mkdir(parents=True, exist_ok=True)
    MANIFEST.write_text(
        json.dumps(dict(sorted(m.items())), ensure_ascii=False, indent=1) + '\n',
        'utf-8')


def state(c: dict, man: dict) -> str:
    p = clip_path(c['clip_id'])
    if not p.exists() or p.stat().st_size == 0:
        return 'missing'
    entry = man.get(c['clip_id'])
    if not entry or entry.get('sha') != c['sha']:
        return 'stale'
    return 'ok'


# ---------------------------------------------------------------- ffmpeg
def ffmpeg() -> str:
    exe = os.environ.get('FFMPEG') or shutil.which('ffmpeg')
    if exe:
        return exe
    try:
        import imageio_ffmpeg  # type: ignore
        return imageio_ffmpeg.get_ffmpeg_exe()
    except ImportError:
        sys.exit('Cần ffmpeg (đặt biến FFMPEG, cài ffmpeg, hoặc pip install imageio-ffmpeg).')


def run(args: list[str]) -> str:
    r = subprocess.run([ffmpeg(), '-hide_banner', '-nostdin', *args],
                       capture_output=True, text=True)
    if r.returncode != 0:
        sys.exit(f'ffmpeg lỗi:\n{r.stderr[-2000:]}')
    return r.stderr


def duration(path: Path) -> float:
    err = run(['-i', str(path), '-f', 'null', '-'])
    times = re.findall(r'time=(\d+):(\d+):([\d.]+)', err)
    if not times:
        m = re.search(r'Duration: (\d+):(\d+):([\d.]+)', err)
        times = [m.groups()] if m else [('0', '0', '0')]
    h, mi, s = times[-1]
    return int(h) * 3600 + int(mi) * 60 + float(s)


TRIM = ('silenceremove=start_periods=1:start_threshold=-45dB:start_silence=0.05,'
        'areverse,'
        'silenceremove=start_periods=1:start_threshold=-45dB:start_silence=0.05,'
        'areverse')
MASTER = (f'{TRIM},loudnorm=I=-16:TP=-1.5:LRA=11,'
          'adelay=120:all=1,apad=pad_dur=0.15')
ENCODE = ['-ar', '44100', '-ac', '1', '-c:a', 'libmp3lame', '-b:a', '128k',
          '-map_metadata', '-1', '-id3v2_version', '0']


def master_file(src: Path, dst: Path, start: float | None = None,
                end: float | None = None) -> float:
    args = []
    if start is not None:
        args += ['-ss', f'{start:.3f}']
    if end is not None:
        args += ['-to', f'{end:.3f}']
    dst.parent.mkdir(parents=True, exist_ok=True)
    run(['-y', *args, '-i', str(src), '-af', MASTER, *ENCODE, str(dst)])
    return duration(dst)


def silences(path: Path, noise='-38dB', min_d=0.22):
    err = run(['-i', str(path), '-af',
               f'silencedetect=noise={noise}:d={min_d}', '-f', 'null', '-'])
    starts = [float(x) for x in re.findall(r'silence_start: ([\d.]+)', err)]
    ends = [(float(a), float(b)) for a, b in
            re.findall(r'silence_end: ([\d.]+) \| silence_duration: ([\d.]+)', err)]
    return [(s, e, d) for s, (e, d) in zip(starts, ends)]


# ---------------------------------------------------------------- lệnh
def by_id() -> dict[str, dict]:
    return {c['clip_id']: c for c in clips()}


def record(man: dict, c: dict, dur: float, source: str, voice: str) -> None:
    man[c['clip_id']] = dict(sha=c['sha'], kind=c['kind'], source=source,
                             voice=voice, duration_ms=round(dur * 1000))


def cmd_script() -> None:
    man = load_manifest()
    DOCS.mkdir(parents=True, exist_ok=True)
    out = DOCS / 'kich_ban_audio.csv'
    with out.open('w', newline='', encoding='utf-8-sig') as f:
        w = csv.writer(f)
        w.writerow(['clip_id', 'bit_id', 'loai', 'level', 'file', 'nguon',
                    'trang_thai', 'van_ban', 'cach_doc'])
        for c in clips():
            src = man.get(c['clip_id'], {}).get('source', '')
            w.writerow([c['clip_id'], c['bit_id'], KIND_LABEL[c['kind']],
                        c['level'], c['path'], src, state(c, man), c['text'],
                        c['spoken'] if c['spoken'] != c['text'] else ''])
    print(f'Đã xuất {out.relative_to(ROOT)}')
    cmd_status()


def trang_thai(man: dict | None = None) -> dict:
    """Đếm đủ / cũ / thiếu theo loại + danh sách clip cần làm lại (TEST-003).

    Phân biệt hai thứ khác nhau (đừng gộp làm cổng đỏ oan):

    - **cũ** (``stale``): clip **đã thu rồi** mà câu chữ đã đổi (sha lệch) →
      audio sai với chữ, phải làm lại.
    - **mất** (``mat``): đã thu rồi (có dòng manifest) mà file mp3 không còn →
      app sẽ câm ở clip đó.
    - **thiếu sót** (``thieu_sot``): loại clip **đã thu một phần** (có ít nhất
      một clip của loại đó trong manifest) mà còn clip chưa thu → bộ audio
      không đều. Loại **chưa thu clip nào** (bộ Pali chờ người đọc, D25 · D34)
      không tính: đó là việc còn lại của launch, không phải lỗi của PR.
    """
    man = load_manifest() if man is None else man
    rows: dict = {}
    cu: list[str] = []
    mat: list[str] = []
    chua: dict[str, list[str]] = {}
    da_co: set[str] = set()
    for c in clips():
        rows.setdefault(c['kind'], {'ok': 0, 'stale': 0, 'missing': 0})
        st = state(c, man)
        rows[c['kind']][st] += 1
        if c['clip_id'] in man:
            da_co.add(c['kind'])
        if st == 'stale':
            cu.append(c['clip_id'])
        elif st == 'missing':
            if c['clip_id'] in man:
                mat.append(c['clip_id'])
            else:
                chua.setdefault(c['kind'], []).append(c['clip_id'])
    thieu_sot = [cid for k, ids in chua.items() if k in da_co for cid in ids]
    total = {'ok': 0, 'stale': 0, 'missing': 0}
    print(f"{'Loại':<20}{'đủ':>5}{'cũ':>5}{'thiếu':>7}  launch")
    for k in KINDS:
        r = rows.get(k, {'ok': 0, 'stale': 0, 'missing': 0})
        for s in total:
            total[s] += r[s]
        print(f"{KIND_LABEL[k]:<20}{r['ok']:>5}{r['stale']:>5}{r['missing']:>7}  "
              f"{'bắt buộc' if k in REQUIRED else 'thêm'}")
    print(f"{'Tổng':<20}{total['ok']:>5}{total['stale']:>5}{total['missing']:>7}")
    voices: dict[str, int] = {}
    for v in man.values():
        voices[v.get('voice') or '(không ghi)'] = voices.get(v.get('voice') or '(không ghi)', 0) + 1
    if voices:
        print('Giọng: ' + ' · '.join(f'{k}: {n}' for k, n in sorted(voices.items())))
    known = {c['clip_id'] for c in clips()}
    orphans = sorted(p.name for p in AUDIO.glob('*.mp3')
                     if p.stem not in known)
    if orphans:
        print('File không thuộc kịch bản:', ', '.join(orphans))
    return {'loai': rows, 'tong': total, 'cu': cu, 'mat': mat,
            'thieu_sot': thieu_sot, 'chua_thu': chua, 'mo_coi': orphans}


def cmd_status(kiem: bool = False) -> int:
    """In bảng trạng thái; trả mã thoát. ``kiem=True`` là cổng CI (TEST-003).

    Mã thoát 1 khi có clip **cũ** (câu chữ đã đổi mà audio chưa làm lại), file
    đã thu bị **mất**, loại đã thu một phần mà còn **thiếu sót**, hoặc có file
    mp3 lạ không thuộc kịch bản. Clip của loại **chưa thu lần nào** (bộ Pali
    chờ người đọc, D25) không làm đỏ: CI chạy trên mọi PR sẽ đỏ oan.

    Không có cờ ``--kiem`` thì hành vi như cũ: chỉ in bảng, mã thoát 0.
    """
    t = trang_thai()
    if not kiem:
        return 0
    cu, mat, sot = t['cu'], t['mat'], t['thieu_sot']
    print(f'\nCổng audio (--kiem): {len(cu)} clip cũ · {len(mat)} file đã thu bị mất '
          f'· {len(sot)} clip thiếu trong loại đã thu · {len(t["mo_coi"])} file lạ')
    for nhan, ids in (('CŨ so với câu chữ (cần làm lại)', cu),
                      ('có trong manifest nhưng MẤT file mp3', mat),
                      ('THIẾU trong loại đã thu một phần', sot)):
        if ids:
            print(f'⚠️  {nhan}: ' + ', '.join(ids[:40]) + (' …' if len(ids) > 40 else ''))
    if t['mo_coi']:
        print('⚠️  File mp3 không thuộc kịch bản: ' + ', '.join(t['mo_coi'][:20]))
    if cu or mat or sot or t['mo_coi']:
        print('→ Làm lại bằng `python3 tool/audio_kit.py master|split`, rồi chạy lại.')
        return 1
    print('✅ Audio khớp câu chữ hiện tại (không clip cũ, không mất file, '
          'không thiếu sót, không file lạ).')
    return 0


def cmd_batches(kind: str, max_chars: int = 1400, only_todo: bool = True) -> None:
    man = load_manifest()
    todo = [c for c in clips() if c['kind'] == kind
            and (not only_todo or state(c, man) != 'ok')]
    batches, cur, size = [], [], 0
    for c in todo:
        n = len(c['spoken']) + 2
        if cur and size + n > max_chars:
            batches.append(cur)
            cur, size = [], 0
        cur.append(c)
        size += n
    if cur:
        batches.append(cur)
    print(json.dumps([{'ids': ','.join(c['clip_id'] for c in b),
                       'text': '\n\n'.join(c['spoken'] for c in b),
                       'chars': sum(len(c['spoken']) for c in b)}
                      for b in batches], ensure_ascii=False, indent=1))


def opt(args: list[str], name: str, default: str) -> str:
    if name in args:
        i = args.index(name)
        val = args[i + 1]
        del args[i:i + 2]
        return val
    return default


def cmd_master(args: list[str]) -> None:
    source = opt(args, '--source', 'human')
    voice = opt(args, '--voice', '')
    src, cid = Path(args[0]), args[1]
    c = by_id()[cid]
    man = load_manifest()
    d = master_file(src, clip_path(cid))
    record(man, c, d, source, voice)
    save_manifest(man)
    print(f'{cid}: {d:.2f}s → {c["path"]}')


PUNCT = r'[,;:.?!…—–()]'
SYL = r"[^\s\-–—()“”\"':;,.?!…]+"
# Phạt khi một dấu câu không có quãng lặng tương ứng (giọng đọc lướt qua).
SKIP = {'comma': 0.25, 'mid': 0.45, 'sent': 1.6}


def phrases(items: list[dict]) -> list[list]:
    """Cả lô thành chuỗi cụm từ: [số âm tiết, loại ranh giới sau cụm, câu số]."""
    out: list[list] = []
    for k, c in enumerate(items):
        buf: list[str] = []
        for tok in re.split(f'({PUNCT}+)', c['spoken']):
            if tok and re.fullmatch(f'{PUNCT}+', tok):
                syl = len(re.findall(SYL, ''.join(buf)))
                if syl:
                    kind = ('sent' if re.search(r'[.?!…]', tok)
                            else 'comma' if tok.strip() == ',' else 'mid')
                    out.append([syl, kind, k])
                    buf = []
            else:
                buf.append(tok)
        syl = len(re.findall(SYL, ''.join(buf)))
        if syl:
            out.append([syl, 'sent', k])
        out[-1][1] = 'item'
    return out


def align(src: Path, items: list[dict]):
    """Căn cưỡng bức theo cụm từ: mỗi dấu câu của văn bản được ghép với một
    quãng lặng trong bản đọc (hoặc bỏ qua, có phạt), quãng lặng thừa cũng bị
    phạt; độ dài từng cụm phải khớp số âm tiết × tốc độ đọc (quy hoạch động).
    Ranh giới giữa hai câu bắt buộc phải là một quãng lặng.
    Trả về ([(bắt đầu, kết thúc, sai số log, số âm tiết)], tổng, số quãng lặng)."""
    total = duration(src)
    sil = [x for x in silences(src) if x[0] > 0.05 and x[1] < total - 0.05]
    ph = phrases(items)
    n_ph = len(ph)
    pts = [(0.0, 0.0, 0.0)] + sil + [(total, total, 0.0)]
    m = len(pts)
    rate = (total - sum(d for *_, d in sil)) / sum(x[0] for x in ph)
    cum = [0]
    for x in ph:
        cum.append(cum[-1] + x[0])
    inf = float('inf')
    dp = [[inf] * m for _ in range(n_ph + 1)]
    back: list[list] = [[None] * m for _ in range(n_ph + 1)]
    dp[0][0] = 0.0
    for b in range(1, n_ph + 1):
        for j in range(1, m):
            if (b == n_ph) != (j == m - 1):
                continue
            for b0 in range(max(0, b - 6), b):
                skipped = [ph[q - 1][1] for q in range(b0 + 1, b)]
                if 'item' in skipped:
                    continue
                pen = sum(SKIP[kd] for kd in skipped)
                syl = cum[b] - cum[b0]
                for j0 in range(max(0, j - 6), j):
                    if dp[b0][j0] == inf:
                        continue
                    extra = pts[j0 + 1:j]
                    spur = sum(0.4 + 2.0 * d for *_, d in extra)
                    t = pts[j][0] - pts[j0][1] - sum(d for *_, d in extra)
                    if t <= 0:
                        continue
                    err = math.log(t / (rate * syl))
                    cost = dp[b0][j0] + pen + spur + 4.0 * min(1.0, syl / 6) * err * err
                    if cost < dp[b][j]:
                        dp[b][j], back[b][j] = cost, (b0, j0)
    if dp[n_ph][m - 1] == inf:
        sys.exit('Không căn được bản đọc với văn bản.')
    match, b, j = {}, n_ph, m - 1
    while b > 0:
        match[b] = j
        b, j = back[b][j]
    gaps = [pts[0]] + [pts[match[b]] for b in range(1, n_ph)
                       if ph[b - 1][1] == 'item'] + [pts[-1]]
    out = []
    for k, (g0, g1) in enumerate(zip(gaps[:-1], gaps[1:])):
        syl = sum(x[0] for x in ph if x[2] == k)
        inner = sum(d for s0, e0, d in sil if s0 >= g0[1] and e0 <= g1[0])
        speech = max(g1[0] - g0[1] - inner, 0.01)
        out.append(((g0[0] + g0[1]) / 2, (g1[0] + g1[1]) / 2,
                    math.log(speech / (rate * syl)), syl))
    return out, total, len(sil)


def cmd_split(args: list[str]) -> None:
    """Cắt một bản đọc nhiều câu (cách nhau bằng dòng trống) thành từng clip.
    Căn theo từng dấu câu (xem align); câu nào có tốc độ đọc lệch quá 0,3 + 0,8/số âm tiết
    (log) so với cả lô thì coi là cắt sai và không ghi gì cả."""
    source = opt(args, '--source', 'tts')
    voice = opt(args, '--voice', '')
    force = '--force' in args
    args = [a for a in args if a != '--force']
    src, ids = Path(args[0]), args[1].split(',')
    table = by_id()
    items = [table[i] for i in ids]
    segs, total, nsil = align(src, items)
    print(f'{src.name}: {total:.1f}s, {len(items)} câu, {nsil} quãng lặng')
    bad = []
    for (a, b, err, syl), c in zip(segs, items):
        # câu rất ngắn (tên Bit) dao động tự nhiên nhiều hơn
        flag = '' if abs(err) <= 0.3 + 0.8 / syl else '  ← lệch'
        if flag:
            bad.append(c['clip_id'])
        print(f'  {c["clip_id"]:<18}{a:7.2f}–{b:7.2f}  sai số {err:+.2f}{flag}')
    if bad and not force:
        sys.exit('Không ghi: ' + ', '.join(bad)
                 + ' lệch nhiều → đọc lại lô nhỏ hơn, hoặc --force sau khi nghe.')
    man = load_manifest()
    for (a, b, _, _), c in zip(segs, items):
        d = master_file(src, clip_path(c['clip_id']), a, b)
        record(man, c, d, source, voice)
    save_manifest(man)
    print(f'Đã ghi {len(items)} clip.')


def cmd_export_lots(args: list[str]) -> None:
    """Xuất văn bản theo lô để đọc bằng phần mềm/giọng khác (ví dụ một giọng
    sách nói Thầy đã có). Mỗi lô là một file .txt, các câu cách nhau bằng dòng
    trống. Đọc xong, đặt file audio cùng tên (lo_01.mp3, lo_01.wav…) vào thư
    mục rồi chạy `nhap-lo`."""
    out = Path(opt(args, '--out', str(DOCS / 'lo_doc')))
    max_chars = int(opt(args, '--max', '1400'))
    kinds = args or ['name_vi', 'fact_vi']
    out.mkdir(parents=True, exist_ok=True)
    for old in out.glob('lo_*.txt'):
        old.unlink()
    table, lots, n = {}, [], 0
    for kind in kinds:
        cur, size = [], 0
        todo = [c for c in clips() if c['kind'] == kind]
        for c in todo + [None]:
            if c is None or (cur and size + len(c['spoken']) + 2 > max_chars):
                if cur:
                    n += 1
                    name = f'lo_{n:02d}'
                    (out / f'{name}.txt').write_text(
                        '\n\n'.join(x['spoken'] for x in cur) + '\n', 'utf-8')
                    table[name] = {x['clip_id']: x['sha'] for x in cur}
                    lots.append((name, kind, len(cur), size))
                cur, size = [], 0
            if c is not None:
                cur.append(c)
                size += len(c['spoken']) + 2
    (out / 'lo_doc.json').write_text(
        json.dumps(table, ensure_ascii=False, indent=1) + '\n', 'utf-8')
    for name, kind, k, size in lots:
        print(f'{name}.txt  {KIND_LABEL[kind]:<16} {k:>3} câu  {size:>5} ký tự')
    print(f'→ {len(lots)} lô trong {out.relative_to(ROOT) if out.is_relative_to(ROOT) else out}')


def cmd_import_lots(args: list[str]) -> None:
    """Cắt các file audio lo_XX.* (đọc từ lô đã xuất) thành từng clip."""
    voice = opt(args, '--voice', '')
    source = opt(args, '--source', 'tts')
    lots_dir = Path(opt(args, '--lots', str(DOCS / 'lo_doc')))
    audio_dir = Path(args[0]) if args else lots_dir
    table = json.loads((lots_dir / 'lo_doc.json').read_text('utf-8'))
    current = by_id()
    done, failed = 0, []
    for name, ids in table.items():
        found = sorted(p for p in audio_dir.glob(f'{name}.*')
                       if p.suffix.lower() in ('.mp3', '.wav', '.m4a', '.ogg',
                                               '.flac', '.aac', '.opus'))
        if not found:
            continue
        changed = [i for i, h in ids.items() if current[i]['sha'] != h]
        if changed:
            print(f'{name}: câu chữ đã đổi từ lúc xuất ({", ".join(changed)}) — bỏ qua, xuất lại lô.')
            failed.append(name)
            continue
        r = subprocess.run([sys.executable, __file__, 'split', str(found[0]),
                            ','.join(ids), '--voice', voice, '--source', source],
                           capture_output=True, text=True)
        print(r.stdout.strip().splitlines()[0] if r.stdout.strip() else name)
        if r.returncode:
            print('  ' + (r.stderr.strip() or r.stdout.strip().splitlines()[-1]))
            failed.append(name)
        else:
            done += 1
    print(f'Xong {done} lô; lỗi/bỏ qua: {", ".join(failed) or "không"}')


def cmd_pali_kit() -> None:
    man = load_manifest()
    lines = [
        '# Kịch bản thu âm Pali — MicroGems (D25)',
        '',
        '> Tự sinh bằng `python3 tool/audio_kit.py pali-kit` — đừng sửa tay.',
        '',
        '## Cách thu',
        '',
        '- **Giọng đọc rõ âm tiết, 120–140 từ/phút, không tụng có giai điệu** (Spec 2.5).',
        '- Đọc theo bản Pali dưới đây (CST/VRI). Nếu thấy chỗ nghi sai chính tả, đọc đúng theo kinh và ghi chú lại.',
        '- Phòng yên tĩnh, điện thoại cách miệng khoảng một gang tay; tắt quạt/điều hòa nếu được.',
        '- Mỗi clip một file, đặt tên đúng cột **Tên file** (ví dụ `dn16_name_pi.m4a`). '
        'Định dạng nào cũng được (m4a, wav, mp3…) — công cụ sẽ tự cắt lặng, chuẩn hóa âm lượng '
        'và chuyển sang MP3 44.1 kHz · mono · 128 kbps.',
        '- Hoặc thu liền một mạch theo từng nhóm, **nghỉ khoảng 2 giây giữa các mục**; con sẽ tự cắt.',
        '- Thu thử 5 clip đầu tiên trước (task 0.2) để duyệt chất lượng, rồi mới thu cả bộ.',
        '',
    ]
    for kind, title in (('name_pi', 'Tên Bit (49 clip)'),
                        ('fact_pi', 'Câu Pali Level 1 (49 clip)')):
        lines += [f'## {title}', '', '| # | Tên file | Bit | Pali | Trạng thái |',
                  '|---|---|---|---|---|']
        k = 0
        for c in clips():
            if c['kind'] != kind:
                continue
            k += 1
            st = {'ok': '✅', 'stale': '♻️ cần thu lại', 'missing': '—'}[state(c, man)]
            text = c['text'].replace('|', '\\|').replace('\n', ' ')
            lines.append(f"| {k} | `{c['clip_id']}` | {c['bit_id']} | {text} | {st} |")
        lines.append('')
    out = DOCS / 'THU_AM_PALI.md'
    out.write_text('\n'.join(lines), 'utf-8')
    print(f'Đã xuất {out.relative_to(ROOT)}')


def main(argv: list[str]) -> None:
    if not argv:
        sys.exit(__doc__)
    cmd, rest = argv[0], argv[1:]
    if cmd == 'script':
        cmd_script()
    elif cmd == 'status':
        sys.exit(cmd_status(kiem='--kiem' in rest))
    elif cmd == 'batches':
        cmd_batches(rest[0], int(rest[1]) if len(rest) > 1 else 1400)
    elif cmd == 'master':
        cmd_master(rest)
    elif cmd == 'split':
        cmd_split(rest)
    elif cmd == 'xuat-lo':
        cmd_export_lots(rest)
    elif cmd == 'nhap-lo':
        cmd_import_lots(rest)
    elif cmd == 'pali-kit':
        cmd_pali_kit()
    else:
        sys.exit(__doc__)


if __name__ == '__main__':
    main(sys.argv[1:])
