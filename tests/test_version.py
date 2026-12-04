import unittest
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parent.parent


class TestVersion(unittest.TestCase):

    def test_version_matches_html(self):
        version = (ROOT / "VERSION").read_text().strip()
        html = (ROOT / "app" / "index.html").read_text()

        match = re.search(r"Versão:\s*([0-9.]+)", html)

        self.assertIsNotNone(
            match,
            "Versão não encontrada no HTML"
        )

        self.assertEqual(
            version,
            match.group(1),
            "A versão do HTML está diferente do arquivo VERSION"
        )


if __name__ == "__main__":
    unittest.main()
