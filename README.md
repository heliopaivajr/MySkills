# 🧠 claude-skills

Repositório pessoal de skills para uso com o **Claude Code**.

Cada skill é uma pasta com um arquivo `SKILL.md` que instrui o Claude sobre como executar tarefas específicas com qualidade e precisão.

---

## 📁 Estrutura

```
claude-skills/
├── docx/                    # Criação e edição de documentos Word (.docx)
├── pdf/                     # Manipulação de PDFs (criar, mesclar, dividir, preencher)
├── pdf-reading/             # Leitura e extração de conteúdo de PDFs
├── pptx/                    # Criação e edição de apresentações PowerPoint (.pptx)
├── xlsx/                    # Criação e manipulação de planilhas Excel (.xlsx)
├── file-reading/            # Roteamento inteligente para leitura de qualquer tipo de arquivo
├── frontend-design/         # Interfaces web com design de alto nível
├── product-self-knowledge/  # Conhecimento atualizado sobre produtos Anthropic
├── ui-ux-pro-max/           # Design intelligence: estilos, paletas, tipografia, UX guidelines
│   ├── design/              # Decisões gerais de UI/UX, acessibilidade, layout responsivo
│   ├── design-system/       # Sistema de design com tokens (primitivo → semântico → componente)
│   ├── brand/               # Identidade de marca, voz, paleta e tipografia
│   ├── ui-styling/          # Componentes React com shadcn/ui e Tailwind CSS
│   ├── banner-design/       # Banners para redes sociais, anúncios e print
│   └── slides/              # Apresentações HTML com Chart.js e design tokens
└── README.md
```

---

## ⚙️ Como usar no Claude Code

### 1. Clone ou baixe este repositório

```bash
git clone https://github.com/seu-usuario/claude-skills.git
```

### 2. Referencie as skills no seu projeto

No arquivo de configuração do Claude Code (`CLAUDE.md` ou `.claude/config`), aponte para a pasta de skills:

```markdown
## Skills disponíveis

As skills estão em: ./claude-skills/

- Documentos Word: ./claude-skills/docx/SKILL.md
- PDFs: ./claude-skills/pdf/SKILL.md
- Leitura de PDFs: ./claude-skills/pdf-reading/SKILL.md
- Apresentações: ./claude-skills/pptx/SKILL.md
- Planilhas: ./claude-skills/xlsx/SKILL.md
- Leitura de arquivos: ./claude-skills/file-reading/SKILL.md
- Frontend: ./claude-skills/frontend-design/SKILL.md
- Produtos Anthropic: ./claude-skills/product-self-knowledge/SKILL.md
- UI/UX Pro Max: ./claude-skills/ui-ux-pro-max/SKILL.md
```

### 3. O Claude irá carregar a skill automaticamente quando necessário

---

## 📌 Skills disponíveis

| Skill | Quando usar |
|---|---|
| `docx` | Criar/editar arquivos `.docx` com formatação profissional |
| `pdf` | Criar, mesclar, dividir, assinar ou preencher PDFs |
| `pdf-reading` | Extrair texto, tabelas ou imagens de PDFs |
| `pptx` | Criar ou editar apresentações `.pptx` |
| `xlsx` | Criar ou manipular planilhas `.xlsx` e `.csv` |
| `file-reading` | Ler qualquer tipo de arquivo enviado pelo usuário |
| `frontend-design` | Criar interfaces web e componentes com design diferenciado |
| `product-self-knowledge` | Consultar informações atualizadas sobre a API e produtos Anthropic |
| `ui-ux-pro-max` | Design intelligence completo: estilos, paletas, tipografia, sistemas de design |
| `ui-ux-pro-max/design` | Decisões de UI/UX, seleção de estilo, acessibilidade, layout responsivo |
| `ui-ux-pro-max/design-system` | Criar sistemas de design com tokens em camadas (primitivo → semântico → componente) |
| `ui-ux-pro-max/brand` | Voz de marca, identidade visual, paleta, tipografia e auditoria de assets |
| `ui-ux-pro-max/ui-styling` | Componentes React acessíveis com shadcn/ui e Tailwind CSS |
| `ui-ux-pro-max/banner-design` | Banners para redes sociais, anúncios digitais e print |
| `ui-ux-pro-max/slides` | Apresentações HTML estratégicas com Chart.js e design tokens |

---

## 🔄 Atualizações

Para adicionar novas skills, basta criar uma nova pasta com o arquivo `SKILL.md` dentro e atualizar este README.

---

> Mantido por: **você** 🙂  
> Compatível com: Claude Code, Claude.ai (com Computer Use)
