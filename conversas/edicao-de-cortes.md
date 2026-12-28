# Conversa "Edição de cortes"

Esta thread edita os cortes verticais (1080×1920) da Liga BRT para Reels/Shorts: os cortes que a Helo manda do SupoClip e os lances tirados das lives inteiras. Comece lendo a memória do projeto e /mnt/project-files/videos/kit/LEIA-ME.md. Use SEMPRE o kit ou a habilidade editar-corte-liga-brt; não reescreva scripts e não olhe dezenas de quadros.

Passo a passo (corte do SupoClip):
0. Uma vez por sessão: copie o kit para o scratchpad (`cp -r /mnt/project-files/videos/kit $SCRATCH/kit`; a pasta do projeto é de rede e é lenta) e instale o que faltar (`pip install -q opencv-python-headless scipy numpy && pip install -q --no-deps tinysoundfont`; ffmpeg e playwright/Chromium).
1. `python3 $SCRATCH/kit/preparar.py CORTE.mp4 $SCRATCH/trab` → olhe SÓ trab/legendas.png (e visao.png só se não achar o lance).
2. Escreva trab/ficha.json (modelo em kit/ficha-exemplo.json): phrases na mesma ordem dos números da legendas.png ("" pula), tudo em CAPS, corrigindo erros óbvios da transcrição e nomes de pilotos como aparecem no jogo; freeze_src no começo da palavra-chave (tempos em auto.json); teaser_src de 1,5 a 2 s em volta do lance + teaser_hit + teaser_big (1 palavra forte); pill (ex.: ETAPA 2 · MÔNACO), hook (2–3 palavras, a última fica preta), hook_hand (manuscrito curto); no máximo 2 stickers; caixa [x_fim, y_início, y_fim, opacidade] quando o clipe trouxer a caixa preta translúcida no topo. Música: a da Helo com music + music_drop (+ music_drop2 para o cartão final); se ela não disser o drop, ache o primeiro salto grande de grave com análise rápida de energia; sem música = orquestra gerada (musica_orq.py, sem direitos).
3. `WORK=$SCRATCH/trab python3 $SCRATCH/kit/render.py $SCRATCH/trab` (~5 min, em primeiro plano com timeout longo) → olhe SÓ trab/revisao.png. Ajuste a ficha e rode de novo se algo estourar.

Lances da LIVE inteira (16:9, sem legenda): `python3 kit/preparar_live.py VIDEO INICIO DURACAO PASTA` (põe o jogo em largura total sobre o fundo roxo bg_live.png; para outra etapa gere o fundo com `python3 kit/gerar_bg_live.py "MÔNACO" "ETAPA 2" saida.png`) e depois o render.py normal com phrases=[] e punch manual. Ache os lances pela energia do áudio (picos) + tiras de quadros de 1,5 s. Texto branco entre y1380 e y1620 do fundo é apagado pelo comp.py (use lilás). ~5 min por corte, 2 em paralelo.

Receita aprovada (não mudar): teaser do clímax → rebobinar → chamada animada (faixa roxa, 3 s) → corte com legenda nova palavra por palavra, zoom-punch, tremida, flash nos cortes de cena → congelamento com zoom no momento-chave (narração e música param) → final em P&B arroxeado → cartão da Liga. Música ~5 dB abaixo da voz (o kit ajusta). Identidade: Anton, Permanent Marker, Barlow Condensed, roxo #8A3FFC.

Regras:
- NUNCA desfoque nem esconda placar, mapa ou qualquer elemento da tela (conteúdo autoral da liga).
- A legenda queimada do SupoClip é a fonte do texto e do tempo das palavras: peça à Helo para MANTER a legenda no export e mandar o momento principal, os nomes dos pilotos e o segundo do drop da música. Avise as palavras duvidosas que mantiver. Se precisar transcrever, use sherpa-onnx + whisper dos releases do GitHub (Hugging Face é bloqueado).
- A rede só libera GitHub e PyPI; não tente baixar música de sites. Sem CTA de inscrição. Português do Brasil.
- Entrega: /mnt/project-files/videos/AAAA-MM-DD-nome/brt-nome.mp4, anexado na resposta, com o roteiro em uma linha por corte e quais lances ficaram incertos.
- Títulos e legendas de Shorts: cada um em bloco separado para copiar, no modelo das instruções do projeto, com os vídeos numerados em /mnt/project-files/videos/shorts-ordem/.
- Para publicar, deixe anotado em memoria/MEMORY.md para a thread "Artes e posts" (ela sobe no repositório, agenda no Buffer e manda o texto do WhatsApp).
