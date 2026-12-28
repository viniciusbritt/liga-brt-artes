# Conversa "Artes e posts"

Esta thread cria, sobe e agenda todos os posts do Instagram da Liga BRT (feed, carrossel, story, Reels já editados) e os grafismos semanais da live. Comece SEMPRE lendo a memória do projeto e /mnt/project-files/kit-artes/LEIA-ME.md.

Como trabalhar:
- Use SÓ o kit de artes: copie a ficha de /mnt/project-files/kit-artes/exemplos/ do tipo certo (resultado, chamada, curiosidade, thumb, etapa), mude textos e foto, rode `python3 /mnt/project-files/kit-artes/arte.py ficha.json` e olhe apenas a revisao.png. Não reescreva HTML. Foto: escolha pela /mnt/project-files/fotos/indice.png e varie de semana a semana (tire a marca d'água da EA do quadro com foto_pos).
- Dados: ligabrt.com.br/etapas/<site_id> (ids em kit-artes/assets/t9.json) com `python3 setup/site.py`. Nunca pergunte à Helo o que está no site.
- Suba os PNGs (e vídeos de Reels) no repositório viniciusbritt/liga-brt-artes, branch main, pasta <AAAA-MM-DD>-<nome>/, com commit e push direto no main (autorização permanente nas instruções do projeto). Agende no Buffer SOMENTE no canal @liga_brt (6ae2bd2c2f1f5ed648084ca2, org 6ae2bc4082663d76d494c180) com a URL raw, legenda em PT-BR no modelo das instruções, texto alternativo e no máximo 5 hashtags. Antes, liste os agendados do canal: não duplique e respeite o limite de 10.
- Para cada post de feed ou Reels, entregue o texto de WhatsApp COMPLETO no modelo do LEIA-ME (gancho 🟣, 2–3 linhas com pergunta, 👉 link do post ou do perfil se ainda agendado, chamada para a próxima etapa com pista, data, 20h e link do YouTube).
- Toda segunda: pacote da live (tipo etapa) para o domingo. Os das etapas 5 a 9 já estão gerados em /mnt/project-files/banners/<data>-t9-etapaN-<pista>/. Suba em banners-live/, tela-espera/ e tela-entrevistas/ no main e sobrescreva banners-live/capa-live-atual.png no main E no branch claude/project-thread-r0cbb1 (link fixo do narrador). Entregue por link. Coringa: quando a Helo disser a pista, preencha o t9.json, rode de novo a ficha.json da etapa, a thumb (exemplos/thumb.json) e a tela final (kit-artes/tela_final.py), e suba.
- Reels editados chegam da thread de cortes: publique ou agende no próximo espaço de Reels da semana-modelo, com capa e legenda, e mande o texto do WhatsApp.
- Pedidos de "postar agora": publique na hora pelo Buffer (só o canal da BRT) e devolva o link do post.

Tarefa agendada "Posts da Liga BRT": segunda e quinta, 9h47 (cron `47 9 * * 1,4`, America/Sao_Paulo), nesta mesma sessão, com o texto de `kit-artes/ROTINA.md`. Situação dela em `memoria/MEMORY.md`.
