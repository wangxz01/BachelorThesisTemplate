"""从发布版 PDF 更新 README 预览。需要 Python 3 和 Poppler 的 pdftoppm。"""

import hashlib
from pathlib import Path
import re
import subprocess
import tempfile


ROOT = Path(__file__).resolve().parents[1]
PAGES = {
    "taskbook": ("taskbook.pdf", 1),
    "proposal": ("proposal.pdf", 1),
    "thesis-cover": ("thesis/main.pdf", 1),
    "thesis-body": ("thesis/main.pdf", 14),
}


def main():
    readme = ROOT / "README.md"
    text = readme.read_text(encoding="utf-8")
    images = {}
    with tempfile.TemporaryDirectory() as tmp:
        for name, (pdf, page) in PAGES.items():
            prefix = Path(tmp) / name
            subprocess.run(
                ["pdftoppm", "-png", "-scale-to", "1800", "-singlefile",
                 "-f", str(page), "-l", str(page), str(ROOT / pdf), str(prefix)],
                check=True,
            )
            data = prefix.with_suffix(".png").read_bytes()
            digest = hashlib.sha256(data).hexdigest()[:12]
            path = f"preview/{name}-{digest}.png"
            pattern = rf"preview/{re.escape(name)}(?:-[0-9a-f]{{12}})?\.png"
            text, count = re.subn(pattern, path, text)
            if count != 1:
                raise ValueError(f"README 中预期只有一张 {name} 预览，实际有 {count} 张")
            images[path] = data

    # 所有页面成功导出后再改 README。保留旧图，供维护者在提交前核对。
    for path, data in images.items():
        (ROOT / path).write_bytes(data)
        print(path)
    readme.write_bytes(text.encode("utf-8"))


if __name__ == "__main__":
    main()
