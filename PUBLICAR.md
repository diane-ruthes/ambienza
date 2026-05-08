# Como publicar o portfólio no GitHub

Diane, escolha **um dos três caminhos** abaixo. O **Caminho 1** é o mais simples.

---

## Caminho 1 — Pelo navegador (sem instalar nada)

Esse é o jeito mais fácil. Você só precisa de uma conta no GitHub.

### Passo 1 — Criar o repositório
1. Acesse https://github.com/new
2. **Repository name:** `ambienza`
3. Marque como **Public**
4. **NÃO** marque "Add a README file"
5. Clique em **Create repository**

### Passo 2 — Subir os arquivos
1. Na página do repositório recém-criado, clique em **"uploading an existing file"** (link no meio da tela).
2. Abra a pasta `site` no Windows Explorer (essa pasta aqui).
3. **Selecione todos os arquivos** dentro da pasta `site`:
   - `index.html`
   - `README.md`
   - a pasta `assets` (com os dois PNGs dentro)
4. Arraste todos para a área de upload no GitHub.
5. Em "Commit changes", deixe a mensagem padrão e clique em **Commit changes**.

> Se você tem uma pasta `.git` aparecendo dentro de `site`, **delete-a antes** (ela ficou de uma tentativa anterior).

### Passo 3 — Ativar o GitHub Pages
1. No repositório, vá em **Settings → Pages** (menu lateral).
2. Em **Source**, selecione **Deploy from a branch**.
3. **Branch:** `main` · **Folder:** `/ (root)` · clique em **Save**.
4. Aguarde 1–2 minutos. Sua página estará no ar em:
   `https://SEU-USUARIO.github.io/ambienza/`

Pronto! Já pode compartilhar o link.

---

## Caminho 2 — Script de 1 clique (Windows)

Se você já tem o **Git** instalado (https://git-scm.com/download/win):

1. Crie o repositório vazio em https://github.com/new (nome: `ambienza`, público, **sem** README inicial).
2. Dentro da pasta `site`, dê **duplo clique no arquivo `publicar.bat`**.
3. Siga as instruções na tela. Quando pedir, digite seu usuário GitHub.
4. Na primeira vez, uma janela do navegador pode abrir para você autorizar o git a acessar sua conta — autorize com sua conta GitHub.
5. Pronto. O script termina mostrando o link da sua página.
6. Ative o GitHub Pages como descrito no **Passo 3** do Caminho 1.

---

## Caminho 3 — GitHub Desktop (visual, sem terminal)

Se preferir uma interface gráfica:

1. Baixe e instale: https://desktop.github.com
2. Abra o GitHub Desktop e faça login com sua conta.
3. Em **File → Add local repository**, aponte para a pasta `site`.
4. Como ainda não é um repositório, ele oferece **"create a repository"** — aceite.
5. Clique em **Publish repository** no topo.
6. **Name:** `ambienza` · desmarque "Keep this code private" · clique em **Publish**.
7. Ative o GitHub Pages como descrito no **Passo 3** do Caminho 1.

---

## Atualizar o site no futuro

Depois de publicado, qualquer alteração nos arquivos pode ser enviada por:

- **Caminho 1**: pelo botão "Add file → Upload files" no GitHub.
- **Caminho 2/3**: rodar `publicar.bat` de novo (ele faz commit + push) ou usar o GitHub Desktop.

---

## Dúvidas comuns

**"Aparece um erro de autenticação"** → Na primeira vez, o Git/GitHub Desktop pede para você fazer login via navegador. Aceite e tente novamente.

**"Minha página não aparece"** → Aguarde até 5 minutos após ativar o Pages. Verifique em **Settings → Pages** se aparece a mensagem verde "Your site is live at...".

**"Quero usar um domínio próprio (ex.: ambienza.com.br)"** → Em Settings → Pages → Custom domain. Você precisará configurar o DNS no provedor onde comprou o domínio.
