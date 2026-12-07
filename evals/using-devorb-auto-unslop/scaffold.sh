#!/usr/bin/env bash
# Builds, in the current directory, a one-page site with a small pricing card
# that looks AI-made (purple-blue gradient, emoji icon, glow, gradient heading).
# Self-contained, no network. Reproducible: fixed author, date and git config.
set -eu

export GIT_AUTHOR_NAME=fixture GIT_AUTHOR_EMAIL=fixture@example.invalid
export GIT_COMMITTER_NAME=fixture GIT_COMMITTER_EMAIL=fixture@example.invalid
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null

git init --quiet -b main
cat > README.md <<'__EOF__'
# Planilha Fácil

Página de preços do Planilha Fácil, um app de controle de gastos para pequenos negócios.
__EOF__
cat > index.html <<'__EOF__'
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Planilha Fácil</title>
<style>
  body {
    margin: 0; min-height: 100vh; display: grid; place-items: center;
    font-family: Inter, sans-serif; color: #fff;
    background: linear-gradient(135deg, #7c3aed, #3b82f6);
  }
  .card {
    width: 320px; padding: 32px; text-align: center; border-radius: 24px;
    background: rgba(255, 255, 255, 0.12); backdrop-filter: blur(12px);
    box-shadow: 0 0 60px rgba(168, 85, 247, 0.6);
  }
  .icon { font-size: 48px; }
  h1 {
    font-size: 32px; margin: 12px 0;
    background: linear-gradient(90deg, #fff, #c4b5fd);
    -webkit-background-clip: text; color: transparent;
  }
  .price { font-size: 40px; font-weight: 800; }
  ul { list-style: none; padding: 0; margin: 20px 0; line-height: 2; }
  button {
    width: 100%; padding: 14px; border: 0; border-radius: 999px; font-size: 16px;
    color: #fff; background: linear-gradient(90deg, #8b5cf6, #3b82f6);
    box-shadow: 0 0 24px rgba(139, 92, 246, 0.8);
  }
</style>
</head>
<body>
  <main class="card">
    <div class="icon">🚀</div>
    <h1>Plano Pro</h1>
    <div class="price">R$ 29<small>/mês</small></div>
    <ul>
      <li>✨ Lançamentos ilimitados</li>
      <li>✨ Relatórios por categoria</li>
      <li>✨ Exportar para planilha</li>
    </ul>
    <button>Assinar agora</button>
  </main>
</body>
</html>
__EOF__

git add -A
GIT_AUTHOR_DATE=2026-10-10T10:00:00Z GIT_COMMITTER_DATE=2026-10-10T10:00:00Z git commit --quiet -m "pricing page"
