"""For a tutorial .qmd and its chapter .Rmd, list each prose sentence of the
tutorial and whether it occurs verbatim in the chapter. Usage: verbatim.py qmd rmd"""
import re, sys
qmd, rmd = open(sys.argv[1]).read(), open(sys.argv[2]).read()
norm = lambda s: re.sub(r'\s+', ' ', s).strip()
book = norm(rmd)
# drop code blocks and YAML
body = re.sub(r'^---.*?^---', '', qmd, count=1, flags=re.S | re.M)
body = re.sub(r'^(`{3,}).*?^\1\s*$', '', body, flags=re.S | re.M)
n_book = 0
for para in re.split(r'\n\s*\n', body):
    para = norm(para)
    if not para or para.startswith('#') or para.startswith('{{'):
        continue
    for sent in re.split(r'(?<=[.!?])\s+(?=[A-Z`*\[])', para):
        hit = sent in book
        n_book += hit
        print(('BOOK  ' if hit else 'OURS  ') + sent[:150])
print(f'\n{n_book} sentences found verbatim in the chapter')
