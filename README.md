# zed-config

Minha configuração do [Zed](https://zed.dev) para trabalhar como no VS Code, com SSH remoto e Claude Code. Feita no Linux, com o Zed 1.33.

## Instalar

```bash
git clone https://github.com/ArcoverdePedro/zed-config.git
cd zed-config
./install.sh
```

Depois, reinicie o Zed. As extensões são instaladas na abertura.

O script **substitui** `settings.json` e `keymap.json` em `~/.config/zed`. Se já existirem, ele guarda uma cópia com final `.bak-DATA` na mesma pasta.

> [!WARNING]
> Esta configuração usa `"trust_all_worktrees": true`: o Zed não pergunta antes de confiar em uma pasta, e as configurações e servidores de linguagem do projeto rodam direto. Se você abre código de terceiros, mude para `false`.

## Atalhos

A base é o mapa de teclas `VSCode` do próprio Zed. Estes são os que adicionei:

### Claude Code e SSH

| Atalho | O que faz |
|---|---|
| `Ctrl+Esc` | Abre ou foca o painel do agente |
| `Ctrl+Shift+Esc` | Nova conversa com o Claude |
| `Alt+K` | Envia o trecho selecionado para a conversa |
| `Ctrl+Alt+O` | Abre a lista de servidores SSH |

### Edição

| Atalho | O que faz |
|---|---|
| `Ctrl+↑` / `Ctrl+↓` | Vai ao parágrafo anterior / próximo |
| `Ctrl+Shift+↑` / `Ctrl+Shift+↓` | O mesmo, selecionando |
| `Ctrl+,` / `Ctrl+.` | Vai ao início / fim da linha |
| `Ctrl+Shift+,` / `Ctrl+Shift+.` | O mesmo, selecionando |
| `Ctrl+K` e depois `.` | Correção rápida (Quick Fix) |

Com o cursor no editor, `Ctrl+,` não abre as configurações e `Ctrl+.` não abre a correção rápida, que são os padrões do Zed. Para as configurações, use `Ctrl+Shift+P` e busque `zed: open settings`.

### Já vêm no Zed

| Atalho | O que faz |
|---|---|
| `Ctrl+Shift+P` ou `F1` | Paleta de comandos |
| `Ctrl+Shift+F` | Busca no projeto |
| `Ctrl+Shift+E` | Arquivos |
| `Ctrl+Shift+G` | Git |
| `Ctrl+Shift+X` | Extensões |
| `` Ctrl+` `` | Terminal |
| `F12` | Vai para a definição |
| `F5` | Inicia a depuração |

## O que foi configurado

Tudo está em [`settings.json`](settings.json):

| Como no VS Code | Configuração no Zed |
|---|---|
| Formatar ao salvar | `format_on_save` |
| Error Lens (erros na própria linha) | `diagnostics.inline` |
| Git autofetch, a cada 180 s | `git.auto_fetch` |
| Escopo fixo no topo do editor | `sticky_scroll` |
| Colchetes coloridos | `colorize_brackets` |
| Cada pasta em uma janela | `default_open_behavior` e `cli_default_open_behavior` |
| Extensões | `auto_install_extensions` |
| Extensão Claude Code | `agent_servers.claude-acp` |
| Remote-SSH | `read_ssh_config` |

## SSH remoto

O Zed lê os servidores do `~/.ssh/config`. Para adicionar um:

```sshconfig
Host meu-servidor
  HostName servidor.exemplo.com
  User usuario
```

Depois, use `Ctrl+Alt+O` ou abra pelo terminal:

```bash
zed ssh://meu-servidor/home/usuario/projeto
```

- Na primeira conexão, o Zed instala um componente em `~/.zed_server` no servidor.
- As portas não são encaminhadas automaticamente. Configure [`port_forwards`](https://zed.dev/docs/remote-development#port-forwarding).

## Claude Code

O Claude roda no painel do agente do Zed. Se ele pedir acesso, digite `/login` na conversa. Em projetos remotos, talvez seja preciso fazer login de novo.

## Como foi feito

1. Comparei minhas configurações, atalhos e extensões do VS Code com o que o Zed oferece.
2. Ativei os recursos equivalentes em `settings.json`.
3. Trouxe meus atalhos do VS Code para `keymap.json`.
4. Conferi opções e ações com o código do Zed 1.33.0.

## Desfazer

Em `~/.config/zed`, copie os arquivos `.bak-DATA` de volta para `settings.json` e `keymap.json`. Se não havia `keymap.json` antes, apague o novo. As extensões são removidas pelo próprio Zed, em `Ctrl+Shift+X`.
