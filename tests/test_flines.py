import importlib.util
from importlib.machinery import SourceFileLoader
import io
import tempfile
import unittest
from pathlib import Path

SCRIPT = Path(__file__).resolve().parents[1] / "flines"
loader = SourceFileLoader("flines", str(SCRIPT))
spec = importlib.util.spec_from_loader("flines", loader)
flines = importlib.util.module_from_spec(spec)
loader.exec_module(flines)


class FlinesTests(unittest.TestCase):
    def test_reports_only_over_limit(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "sample.txt"
            path.write_text("short\n123456\n1234567\n", encoding="utf-8")
            output = io.StringIO()
            total, matches, error = flines.inspect_file(path, 6, False, output)
            self.assertEqual((total, matches), (3, 1))
            self.assertIn("Line 3 | Char 7", output.getvalue())
            self.assertIn("'1234567'", output.getvalue())
            self.assertNotIn("Line 2", output.getvalue())

    def test_unicode_counts_as_characters(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "unicode.txt"
            path.write_text("ééé\n", encoding="utf-8")
            output = io.StringIO()
            total, matches, error = flines.inspect_file(path, 2, False, output)
            self.assertEqual((total, matches), (1, 1))
            self.assertIn("Char 3", output.getvalue())

    def test_recursive_file_order(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "b").mkdir()
            (root / "z.txt").write_text("", encoding="utf-8")
            (root / "b" / "a.txt").write_text("", encoding="utf-8")
            self.assertEqual([p.name for p in flines.iter_files(root)], ["a.txt", "z.txt"])


if __name__ == "__main__":
    unittest.main()
