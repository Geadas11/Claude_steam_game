# UNKNOWN no Unreal — ligar o Claude ao editor (MCP)

O MCP **runreal/unreal-mcp** (licença MIT, <https://github.com/runreal/unreal-mcp>) deixa o
Claude mexer no editor do Unreal que está aberto no teu PC: correr scripts Python do editor,
criar e mudar objetos, ver o que está no nível, tirar capturas do ecrã e mover a câmara.

Tem de correr **no mesmo PC que o Unreal**. Uma sessão do Claude na nuvem não lhe chega: o
Claude Code tem de estar aberto no teu PC (app Claude Desktop ou terminal).

## 1. O que instalar (uma vez)

1. **Epic Games Launcher** → separador Unreal Engine → instala o **Unreal Engine 5.5** (ou mais
   recente). Precisa de ~100 GB livres e de uma placa gráfica com DirectX 12.
2. **Node.js LTS** — <https://nodejs.org> (o MCP corre com `npx`).
3. **Claude Code** no teu PC: na app **Claude Desktop**, separador Code; ou no terminal
   `npm install -g @anthropic-ai/claude-code`.

## 2. Criar o projeto no Unreal

1. Abre o Unreal → **Games** → **Blank** (ou **First Person**, que já traz o jogador com câmara).
2. Tipo **Blueprint**, **Desktop**, qualidade **Maximum**, sem Starter Content.
3. Nome: `UNKNOWN`. Pasta: fora da pasta do jogo Godot (por exemplo `Documentos\Unreal\UNKNOWN`).

## 3. Ligar o Python no projeto (obrigatório para o MCP)

1. **Edit → Plugins** → procura **Python Editor Script Plugin** → ativa → reinicia o editor.
2. **Edit → Project Settings** → procura **Python** → ativa **Enable Remote Execution**.
3. Deixa o editor aberto.

## 4. Registar o MCP no Claude Code

- Dá dois cliques em **`LIGAR_MCP.bat`** (nesta pasta). Faz isto:
  `claude mcp add unreal --scope user -- cmd /c npx -y @runreal/unreal-mcp@0.1.4`
- Se usares a app Claude Desktop sem terminal: junta o conteúdo de `claude_desktop_mcp.json`
  às definições de MCP da app e reinicia-a.

## 5. Experimentar

Com o editor do Unreal aberto, abre o Claude Code na pasta do jogo (`Claude_steam_game`) e pede:

> Usa o MCP do Unreal: diz-me que nível está aberto e tira uma captura do ecrã.

Se responder com o nome do nível e uma imagem, está tudo ligado.

## Problemas comuns

- **"Unexpected token 'C', Connection..."** → o MCP não encontra o editor: confirma o passo 3,
  reinicia o Unreal por completo e fecha/abre o Claude (File → Exit no Windows).
- Processos `node` presos de tentativas antigas → fecha-os no Gestor de Tarefas.
- A firewall do Windows pode perguntar pelo Unreal/Node: permite em **redes privadas**.

## Segurança

O MCP dá ao Claude acesso total ao editor aberto. O Claude Code pede autorização antes de cada
ação; revê o que ele propõe. Não instales outras versões do MCP sem rever (está fixada a 0.1.4).

## Plano

Primeiro um **protótipo**: o Cais Velho à noite, para comparar a qualidade com a versão Godot.
Só depois de o veres decidimos se o jogo inteiro passa para o Unreal (é uma reescrita: a
história em `data/`, textos, fotos e sons aproveitam-se; o código não).
