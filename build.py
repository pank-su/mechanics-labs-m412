# /// script
# requires-python = ">=3.10"
# dependencies = ["pymupdf==1.26.5"]
# ///
"""Сборка выбранной работы или всех трёх с исходными протоколами."""
import argparse
from pathlib import Path
import subprocess
import tempfile

import pymupdf

ROOT = Path(__file__).resolve().parent
LABS = {'tensile': 'physics-report', 'bending': 'report', 'friction': 'report'}


def build(lab):
    source = ROOT / lab
    dest = ROOT / 'pdf' / f'{lab}.pdf'
    dest.parent.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(dir=dest.parent) as tmp:
        body = Path(tmp) / 'body.pdf'
        result = Path(tmp) / 'report.pdf'
        subprocess.run(['typst', 'compile', '--root', str(source), str(source / LABS[lab] / 'index.typ'), str(body)], check=True)
        with pymupdf.open(source / 'protocol-and-cover.pdf') as merged, pymupdf.open(body) as pages:
            merged.insert_pdf(pages)
            merged.save(result, garbage=4, deflate=True)
        result.replace(dest)
    print(dest.relative_to(ROOT))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('lab', choices=[*LABS, 'all'], default='all', nargs='?')
    selection = parser.parse_args().lab
    for name in (LABS if selection == 'all' else [selection]):
        build(name)
