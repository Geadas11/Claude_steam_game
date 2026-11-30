# UNKNOWN — instruções para o Claude

Jogo de terror psicológico na primeira pessoa, Godot 4.3 (Forward+), GDScript, pt-PT, para Steam.
O estado do projeto está em `DEVELOPMENT_STATUS.md` (mantém-no atualizado).

## Supervisor e equipa de agentes
A sessão principal (Opus, `.claude/settings.json`) é o **supervisor**: fala com o autor, decide,
escreve o código e integra. Os agentes em `.claude/agents/` são especialistas (Sonnet/Haiku) que
o supervisor chama; não chamam outros agentes e não fazem commits.

| Agente | Modelo | Quando o supervisor o chama |
|---|---|---|
| `testador` | Haiku | Antes de cada commit; depois de mexer em `scripts/` ou `data/` |
| `revisor-historia` | Sonnet | Depois de escrever/alterar capítulos, diálogos, pistas, emails |
| `qa-mundo-telemovel` | Sonnet | Depois de mexer em cenários 3D, no telemóvel ou nos menus |
| `recursos-lancamento` | Sonnet | Ao juntar recursos externos, antes de builds, para créditos |

O supervisor revê o relatório de cada agente antes de agir: um agente pode enganar-se.
Trabalho pequeno faz-se diretamente, sem agentes.

## Regras do autor
- Commit só com os testes verdes (`tools/check.sh` e `tools/run_tests.sh`); push para o ramo de
  trabalho; nada de PR sem pedido.
- Pedir confirmação antes de usar credenciais, configurar serviços externos ou fazer algo
  irreversível. Avisar antes de qualquer compra ou gasto de créditos.
- Recursos só CC0/domínio público (exceções aprovadas: Inter OFL, Tabler Icons MIT, BlenderKit
  Royalty Free). Nunca marcas registadas.
- Nunca `pkill -f`. Credenciais só em `.env.local` (ignorado pelo git); nunca as mostrar.
- O autor joga no Windows a partir do zip do GitHub (`JOGAR.bat`, `EDITAR.bat`).
- O jogo chama-se UNKNOWN; "Ainda estás acordado?" é só a mensagem da história.
