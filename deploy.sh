#!/usr/bin/env bash
#
# deploy.sh — sobe o site da Trilha de Capacitação em IA para o GitHub
# e publica via GitHub Pages.
#
# Uso:
#   1. Edite as 3 variáveis abaixo (GITHUB_USER, REPO_NAME, BRANCH).
#   2. No terminal, dentro desta pasta:  bash deploy.sh
#
# Pré-requisitos: git instalado e logado no GitHub (token/SSH configurado).
# Opcional: gh (GitHub CLI) — se estiver instalado, o repositório é criado
# e o Pages é ligado automaticamente.

set -euo pipefail

# ===================== EDITE AQUI =====================
GITHUB_USER="seu-usuario"        # seu usuário do GitHub
REPO_NAME="trilha-ia-live"       # nome do repositório a criar
BRANCH="main"                    # branch principal
# =====================================================

echo "==> Pasta: $(pwd)"

# Garante que estamos na pasta certa
if [ ! -f "index.html" ]; then
  echo "ERRO: index.html não encontrado. Rode o script dentro da pasta do site." >&2
  exit 1
fi

# 1. Inicializa o git (se ainda não houver)
if [ ! -d ".git" ]; then
  git init
  git branch -M "$BRANCH"
fi

# 2. Commit
git add .
if git diff --cached --quiet; then
  echo "==> Nada novo para commitar."
else
  git commit -m "Publica site Trilha de Capacitação em IA"
fi

# 3. Cria o repo + remote
REMOTE_URL="https://github.com/${GITHUB_USER}/${REPO_NAME}.git"

if command -v gh >/dev/null 2>&1; then
  echo "==> gh detectado — criando repositório (se não existir) e enviando..."
  if ! gh repo view "${GITHUB_USER}/${REPO_NAME}" >/dev/null 2>&1; then
    gh repo create "${GITHUB_USER}/${REPO_NAME}" --public --source=. --remote=origin --push
  else
    git remote add origin "$REMOTE_URL" 2>/dev/null || git remote set-url origin "$REMOTE_URL"
    git push -u origin "$BRANCH"
  fi
  echo "==> Ligando GitHub Pages (branch ${BRANCH}, pasta raiz)..."
  gh api -X POST "repos/${GITHUB_USER}/${REPO_NAME}/pages" \
    -f "source[branch]=${BRANCH}" -f "source[path]=/" >/dev/null 2>&1 \
    || echo "   (Pages já existia ou precisa ser ligado manualmente — veja abaixo.)"
else
  echo "==> gh não encontrado — usando git puro."
  echo "    Crie o repositório vazio em: https://github.com/new"
  echo "    (nome: ${REPO_NAME}, sem README/.gitignore)"
  read -rp "    Repositório criado? Enter para continuar... " _
  git remote add origin "$REMOTE_URL" 2>/dev/null || git remote set-url origin "$REMOTE_URL"
  git push -u origin "$BRANCH"
  echo ""
  echo "==> Agora ligue o Pages manualmente:"
  echo "    Settings > Pages > Source: 'Deploy from a branch'"
  echo "    Branch: ${BRANCH} / (root) > Save"
fi

echo ""
echo "==> Pronto! Em ~1 min o site estará em:"
echo "    https://${GITHUB_USER}.github.io/${REPO_NAME}/"
