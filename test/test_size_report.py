"""Thử phá báo cáo: thiếu mẫu, biên ngưỡng và không cộng trùng assets."""
import importlib.util
from pathlib import Path
import tempfile
import unittest

SPEC = importlib.util.spec_from_file_location('size_report', Path(__file__).resolve().parents[1] / 'tool/size_report.py')
module = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(module)


class SizeReportTest(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)

    def file(self, path, count):
        file = self.root / path
        file.parent.mkdir(parents=True, exist_ok=True)
        with file.open('wb') as stream:
            stream.truncate(count)

    def test_missing_build_and_samples_are_unknown(self):
        text, errors = module.report(self.root)
        self.assertIn('chưa có mẫu', text)
        self.assertIn('chưa kết luận', text)
        self.assertIn('Chưa thể kết luận dự phóng đầy đủ', text)
        self.assertEqual(errors, [])

    def test_average_excludes_placeholders_and_does_not_shrink(self):
        self.file('assets/audio/one.mp3', 100)
        self.file('assets/audio/two.MP3', 300)
        self.file('assets/audio/license.txt', 10000)
        self.assertEqual(module.projection(self.root / 'assets/audio', module.AUDIO_EXTENSIONS, 203), (2, 200, 40200))
        self.assertEqual(module.projection(self.root / 'assets/audio', module.AUDIO_EXTENSIONS, 1)[2], 0)

    def test_web_includes_assets_no_double_count_and_exact_boundary(self):
        self.file('assets/audio/one.mp3', module.MB)
        self.file('build/web/assets/audio/one.mp3', module.MB)
        self.file('build/web/main.dart.js', 119 * module.MB)
        text, errors = module.report(self.root)
        self.assertIn('120.000/120 MB — **ĐẠT**', text)
        self.assertEqual(errors, [])
        self.file('build/web/extra', 1)
        _, errors = module.report(self.root)
        self.assertEqual(len(errors), 1)
        self.file('build/web/extra', 31 * module.MB)
        self.assertEqual(len(module.report(self.root)[1]), 2)

    def test_image_projection_and_additional_groups(self):
        self.file('assets/bits/a.webp', 500000)
        self.file('assets/lottie/a.json', 100000)
        self.file('assets/audio/a.mp3', 100000)
        text, _ = module.report(self.root)
        self.assertIn('| 1/49 | 0.500 | 24.000 |', text)
        self.assertIn('0.700', text)
        self.assertNotIn('Chưa thể kết luận dự phóng đầy đủ', text)

    def test_annotation_escapes_commands(self):
        self.assertEqual(module.annotation('100%\n::error::x\r'), '100%25%0A::error::x%0D')


if __name__ == '__main__':
    unittest.main()
