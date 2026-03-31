# LinkedIn MCP

MCP server para integração com LinkedIn via Claude Code.

## Instalação

```bash
npx @maheidem/linkedin-mcp install
```

Isso adiciona automaticamente o servidor `linkedin-complete` ao arquivo `~/.claude.json`.

## Configuração adicionada ao `~/.claude.json`

```json
{
  "mcpServers": {
    "linkedin-complete": {
      "command": "npx",
      "args": [
        "-y",
        "--package=@maheidem/linkedin-mcp",
        "linkedin-mcp-server"
      ],
      "env": {
        "LINKEDIN_TOKEN_STORAGE_PATH": "~/.linkedin-mcp/tokens"
      }
    }
  }
}
```

## Autenticação

Após instalar, autentique-se:

```bash
npx @maheidem/linkedin-mcp auth
```

Os tokens são armazenados em `~/.linkedin-mcp/tokens`.

## Verificar status

```bash
npx @maheidem/linkedin-mcp status
```

## Quando usar

Use este MCP quando precisar interagir com o LinkedIn diretamente pelo Claude Code, como:
- Buscar perfis e conexões
- Postar atualizações
- Acessar dados profissionais
