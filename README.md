# Ambienza Soluções Ambientais — Portfólio

Página de portfólio profissional de Diane Ruthes / **Ambienza Soluções Ambientais**.

## Estrutura

```
site/
├── index.html          ← página única (HTML + CSS + JS embutidos)
├── assets/
│   ├── cartao-frente.png
│   └── cartao-verso.png
└── README.md
```

## Como publicar no GitHub Pages

1. Crie um repositório no GitHub (sugestão de nome: `ambienza` ou `ambienza-portfolio`).
2. Faça o upload do conteúdo da pasta `site/` (ou suba a pasta inteira e configure abaixo).
3. No repositório, vá em **Settings → Pages**.
4. Em **Source**, selecione a branch `main` (ou `master`) e a pasta `/ (root)` se você subiu o conteúdo direto, ou `/site` se manteve a subpasta.
5. Salve. Em poucos minutos a página estará no ar em `https://SEU-USUARIO.github.io/NOME-DO-REPO/`.

### Domínio personalizado (opcional)
Se quiser usar um domínio próprio (ex.: `ambienza.com.br`), em **Settings → Pages → Custom domain** informe o domínio e configure o DNS conforme as instruções do GitHub.

## Personalização rápida

| O que mudar | Onde |
|---|---|
| Telefone / WhatsApp | Procure por `5547991826787` no `index.html` |
| E-mail | Procure por `dianeruthes.florestal@gmail.com` |
| Cidade da sede | Procure por `Água Clara` |
| Cores principais | No bloco `:root` do CSS, no topo do `index.html` |

## Tecnologias

- HTML5 + CSS3 (variáveis CSS, grid, flexbox)
- Tipografia: Cormorant Garamond + Inter (Google Fonts)
- SVG inline para o emblema, ícones e mapa
- Sem frameworks, sem dependências externas além de Google Fonts
- Totalmente responsivo (mobile, tablet, desktop)
