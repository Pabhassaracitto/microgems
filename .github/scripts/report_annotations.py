"""Đọc analyze.log / test.log và in annotation GitHub Actions.

Annotation đọc được qua API check-runs, giúp xem kết quả mà không cần tải log.
GitHub giới hạn ~10 annotation mỗi loại cho một step nên gộp nội dung lại.
"""
import os
import re


def read(path):
    try:
        with open(path, encoding="utf-8", errors="replace") as f:
            return f.read()
    except FileNotFoundError:
        return ""


def esc(s):
    return s.replace("%", "%25").replace("\r", "").replace("\n", "%0A")


def emit(level, title, msg):
    print(f"::{level} title={title}::{esc(msg)}")


# ── flutter test ─────────────────────────────────────────
test = read("test.log")
lines = [l for l in test.splitlines() if l.strip()]
summary = next(
    (l for l in reversed(lines) if re.search(r"(All tests passed|Some tests failed|No tests ran|Error)", l)),
    lines[-1] if lines else "(không có test.log)",
)
failed = [l.strip() for l in lines if l.rstrip().endswith("[E]")]
emit("notice", "flutter test", summary)
if failed:
    emit("error", "Failed tests", "\n".join(dict.fromkeys(failed))[:3500])
    # Trích lỗi biên dịch / exception đầu tiên
    m = re.search(r"(?s)(Error: .{0,1500}|Expected: .{0,800})", test)
    if m:
        emit("error", "First test error", m.group(1)[:3000])
elif "Some tests failed" in test or "Compilation failed" in test or "Error:" in test:
    m = re.search(r"(?s)(Error: .{0,2000})", test)
    emit("error", "flutter test", (m.group(1) if m else test[-3000:])[:3000])

# ── flutter analyze ──────────────────────────────────────
analyze = read("analyze.log")
issues = re.findall(r"^\s*(error|warning|info) • (.+?) • (\S+?):(\d+):\d+ • (\S+)", analyze, re.M)
counts = {k: sum(1 for i in issues if i[0] == k) for k in ("error", "warning", "info")}
emit("notice", "flutter analyze",
     f"errors={counts['error']} warnings={counts['warning']} infos={counts['info']}")
errs = [i for i in issues if i[0] == "error"]
warns = [i for i in issues if i[0] == "warning"]
if errs:
    emit("error", "Analyze errors",
         "\n".join(f"{f}:{ln} {m} ({c})" for _, m, f, ln, c in errs[:60])[:3800])
if warns:
    emit("warning", "Analyze warnings",
         "\n".join(f"{f}:{ln} {m} ({c})" for _, m, f, ln, c in warns[:60])[:3800])

# ── content ──────────────────────────────────────────
content = read("content_report.md")
if content:
    m = re.search(r"Lỗi: \*\*(\d+)\*\* · Cảnh báo: (\d+)", content)
    r = re.search(r"Sẵn sàng launch[^:]*: \*\*(\d+/\d+)\*\*", content)
    emit("notice", "content pack",
         (f"errors={m.group(1)} warnings={m.group(2)}" if m else "?") +
         (f" launch_ready={r.group(1)}" if r else ""))
    details = [l for l in content.splitlines() if l.startswith("- ❌") or l.startswith("- ⚠️")]
    if details:
        emit("warning", "content issues", "\n".join(details)[:3800])

# ── build ────────────────────────────────────────────────
build = read("build.log")
if build:
    tail = [l for l in build.splitlines() if l.strip()][-3:]
    emit("notice", "flutter build web", "\n".join(tail))
