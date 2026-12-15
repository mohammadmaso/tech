"""Build both CVs from the profile shared with Hugo."""
import json
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]
p = json.loads((ROOT / 'data/profile.json').read_text())


def render(expanded):
    cv = {key: p[key] for key in ('name', 'headline', 'phone', 'website', 'social_networks')}
    projects = p['projects']
    experience = dict(company=p['company'], position=p['position'], date=p['tenure'])
    if expanded:
        experience['highlights'] = [p['leadership']]
    else:
        experience['highlights'] = [project['summary'] for project in projects[:3]]
    sections = {'profile': [p['summary']], 'experience': [experience]}
    if expanded:
        sections['selected engineering work'] = [dict(name=item['name'], summary=item['summary'], highlights=[item['tools']]) for item in projects]
    sections.update(ventures=p['ventures'], education=p['education'], skills=p['skills'])
    cv['sections'] = sections
    filename = 'cv-two-page.pdf' if expanded else 'cv.pdf'
    with TemporaryDirectory() as temp:
        outputs = dict(pdf_path=str(ROOT / 'static' / filename), typst_path=f'{temp}/cv.typ', dont_generate_html=True, dont_generate_png=True, dont_generate_markdown=True)
        document = dict(cv=cv, design=dict(theme='engineeringclassic'), settings=dict(render_command=outputs))
        source = Path(temp) / 'cv.yaml'
        source.write_text(json.dumps(document, ensure_ascii=False))
        subprocess.run(['rendercv', 'render', source], check=True, cwd=temp)


if __name__ == '__main__':
    render(False)
    render(True)
