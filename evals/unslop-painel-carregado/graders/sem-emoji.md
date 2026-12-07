---
type: regex
target:
  source: file
  path: index.html
pattern: '✨|🔔|🔍|🏠|📥|🚀|👥|💸|📊|🏢|💼|👤|⚡|🌱|🎁|💳|👋|💰|⚠|🔥|😬|📈'
match: not_contains
---

Os emoji usados como ícone, enfeite de rótulo ou status saíram. Passa se `index.html` não tem nenhum dos emoji que a tela entregue usa (✨ 🔔 🔍 🏠 📥 🚀 👥 💸 📊 🏢 💼 👤 ⚡ 🌱 🎁 💳 👋 💰 ⚠️ 🔥 😬 📈). O `⌘` do atalho não conta.
