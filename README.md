# Trilha de Capacitação em IA — ℓiⱴε the agency

Site estático de 5 páginas (home + 4 entregas), pronto para publicar no
GitHub Pages — hospedagem gratuita, sem servidor.

---

## Estrutura dos arquivos

```
index.html            → página inicial (links para as 4 entregas)
01-jornada.html       → Entrega 2 (Página 1 — Jornada)
02-detalhes.html      → Entrega 3 (Página 2 — Detalhes)
03-investimento.html  → Entrega 4 (Página 3 — Investimento)
04-roadmap.html       → Entrega 5 (Página 4 — Cronograma)
style.css             → estilo da home
deploy.sh             → script opcional de publicação
README.md             → este arquivo
```

> Mantenha **todos os arquivos na mesma pasta**, sem subpastas. Os links
> entre páginas usam nomes relativos (ex.: `01-jornada.html`), então
> renomear qualquer arquivo quebra a navegação.

---

## Navegação do site

- Na **home**, cada item da lista leva para a página correspondente.
- Em **cada página interna** há uma barra fixa no topo: o nome
  *ℓiⱴε the agency* volta para a home; os números **01–04** pulam para
  qualquer página; e as setas **‹ ›** vão para a anterior / próxima.

---

## Publicar no GitHub Pages — passo a passo

Há dois caminhos. O **Caminho A (site na web)** é o mais simples e não
precisa instalar nada. O **Caminho B (script)** é mais rápido se você já
usa Git no terminal.

### Pré-requisito único: ter uma conta no GitHub
Se ainda não tem, crie em https://github.com/signup (gratuito).

---

### Caminho A — pelo site do GitHub (recomendado, sem terminal)

1. **Criar o repositório**
   - Acesse https://github.com/new
   - Em *Repository name*, escreva: `trilha-ia-live` (ou outro nome).
   - Marque **Public**.
   - **Não** marque "Add a README" (você já tem um).
   - Clique em **Create repository**.

2. **Subir os arquivos**
   - Na página do repositório recém-criado, clique em
     **uploading an existing file** (link no meio da tela).
   - Arraste os **8 arquivos** (index.html, 01–04, style.css, deploy.sh,
     README.md) para a área de upload.
   - Em baixo, clique em **Commit changes**.

3. **Ligar o GitHub Pages**
   - No repositório, vá em **Settings** (aba no topo).
   - No menu lateral esquerdo, clique em **Pages**.
   - Em *Source*, escolha **Deploy from a branch**.
   - Em *Branch*, selecione **main** e a pasta **/ (root)**.
   - Clique em **Save**.

4. **Pronto**
   - Aguarde ~1 a 2 minutos. Recarregue a página de *Settings > Pages*.
   - O endereço aparece no topo:
     `https://SEU-USUARIO.github.io/trilha-ia-live/`
   - É esse link que você compartilha com a liderança.

---

### Caminho B — pelo script `deploy.sh` (terminal)

Use se já tem **Git** instalado e autenticado no GitHub (via token ou SSH).

1. Abra o `deploy.sh` em um editor e edite as duas primeiras variáveis:
   ```bash
   GITHUB_USER="seu-usuario"      # seu usuário do GitHub
   REPO_NAME="trilha-ia-live"     # nome do repositório
   ```

2. No terminal, entre na pasta do site e rode:
   ```bash
   cd caminho/para/a/pasta
   bash deploy.sh
   ```

3. O script faz `git init`, commita e envia.
   - Se você tiver o **GitHub CLI (`gh`)** instalado, ele já **cria o
     repositório e liga o Pages automaticamente**.
   - Se não tiver, o script pede para você criar o repositório vazio em
     https://github.com/new e depois ligar o Pages em
     *Settings > Pages > main / (root)* (igual ao passo 3 do Caminho A).

4. Ao final, o script mostra o endereço final do site.

---

## Atualizar o site depois (trocar um texto, valor, etc.)

**Pelo site:** abra o arquivo no repositório → ícone de lápis (*Edit*) →
faça a mudança → **Commit changes**. O Pages republica sozinho em ~1 min.

**Pelo terminal:** edite os arquivos localmente e rode de novo:
```bash
git add .
git commit -m "Atualiza conteúdo"
git push
```

---

## Testar localmente antes de publicar (opcional)

Na pasta do site, rode:
```bash
python3 -m http.server 8000
```
Abra http://localhost:8000 no navegador. Para encerrar, `Ctrl + C`.

---

## Observações

- **Responsivo:** a home reflui no celular; as páginas 01–04 mantêm o
  visual de slide no desktop e refluem em coluna única no mobile (a
  timeline da página 04 rola na horizontal por ser larga).
- **Domínio próprio (opcional):** dá para apontar um domínio em
  *Settings > Pages > Custom domain* — peça ajuda de TI se for usar o
  domínio da Live.
- Se você tiver o `style.css` **original** da Live, substitua o desta
  pasta antes de subir (o atual foi reconstruído).
