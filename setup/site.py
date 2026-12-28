"""Lê uma página do ligabrt.com.br como texto. Uso: python3 setup/site.py etapas/212 | temporadas/26"""
import html, re, subprocess, sys
u = 'https://www.ligabrt.com.br/' + sys.argv[1].lstrip('/')
r = subprocess.run(['curl', '-sSfL', '-m', '40', u], capture_output=True, text=True)
if r.returncode:
    sys.exit(f'Não abriu {u}: {r.stderr.strip()}')
t = re.sub(r'(?s)<(script|style)\b.*?</\1>', '', r.stdout)
t = html.unescape(re.sub(r'<[^>]+>', '|', t))
print(re.sub(r'[\s|]*\|[\s|]*', ' | ', t).strip(' |'))
