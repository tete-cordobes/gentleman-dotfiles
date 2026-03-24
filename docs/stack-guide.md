# Ghostty + Zellij + Neovim — Guía de Recursos

## Stack: Gentleman Dots

| Herramienta | Propósito |
|-------------|-----------|
| **Ghostty** | Terminal GPU-accelerated (solo renderiza) |
| **Zellij** | Multiplexor de terminal (paneles, tabs, sesiones) |
| **Neovim** | Editor de código (LazyVim) |
| **Claude Code** | AI assistant en terminal |

---

## 1. GHOSTTY (tu terminal)

| Recurso | Descripción |
|---------|-------------|
| Ghostty Docs (oficial) — https://ghostty.org/docs | Documentación oficial — empieza por aquí |
| Ghostty Setup Guide — https://www.bitdoze.com/ghostty-terminal/ | Guía paso a paso de configuración en Mac |
| Quick Terminal en macOS — https://dbushell.com/2025/04/11/ghostty-macos-quick-terminal/ | Feature clave: Quick Terminal con hotkey global |
| Mitchell Hashimoto — Ghostty & Zig — https://mitchellh.com/writing/ghostty-and-useful-zig-patterns | Charla del creador explicando cómo y por qué lo hizo |
| Dreams of Code — https://dreamsofcode.io/ | Canal YouTube que cubre herramientas de terminal |

### Config básica (tu archivo ~/.config/ghostty/config)

```
font-family = IosevkaTerm NF
font-size = 14
background-opacity = 0.95
background-blur-radius = 20
window-decoration = false
macos-option-as-alt = left
```

---

## 2. ZELLIJ (tu multiplexor)

| Recurso | Descripción |
|---------|-------------|
| Zellij Screencasts (oficial) — https://zellij.dev/screencasts/ | Vídeos oficiales para empezar — LO PRIMERO |
| Zellij Features — https://zellij.dev/features/ | Features explicadas con GIFs |
| Tutorial completo (28 min) — https://www.classcentral.com/course/youtube-zellij-powerful-productivity-in-your-terminal-423042 | YouTube: panes, tabs, layouts |
| Josh Medeski — https://www.joshmedeski.com/ | Experto en workflows de terminal con Zellij |
| sesh (session manager) — https://github.com/joshmedeski/sesh | Gestor de sesiones para Zellij |

### Keybindings esenciales (los 5 que necesitas)

| Keybind | Acción |
|---------|--------|
| `Alt+v` | Split vertical (derecha) |
| `Alt+d` | Split horizontal (abajo) |
| `Alt+h/j/k/l` | Navegar entre paneles |
| `Alt+w` | Cerrar panel |
| `Alt+t` | Nueva tab |
| `Alt+f` | Panel flotante |
| `Alt+z` | Fullscreen panel |

---

## 3. EL COMBO: Ghostty + Zellij + Claude Code + Neovim

| Recurso | Descripción |
|---------|-------------|
| Daniel Miessler — Claude Code + Neovim + Ghostty — https://danielmiessler.com/blog/claude-code-neovim-ghostty-integration | EXACTAMENTE tu setup: Ghostty con Claude Code y Neovim |
| Replacing Cursor con Neovim — https://danielmiessler.com/blog/replacing-cursor-with-neovim-claude-code | Por qué dejar Cursor por Neovim + Claude Code |
| Ghostty + Zellij + Fish — https://romanzipp.com/blog/ghostty-zellij-fish-shell | Setup completo paso a paso |
| Ghostty + Zellij + Vim-Ollama — https://freshbrewed.science/2025/02/27/terminals.html | Stack completo con LLMs locales |

### Layout típico de trabajo

```
┌─────────────────────┬─────────────────────┐
│                     │                     │
│    Claude Code      │      Neovim         │
│    (Alt+v split)    │    (tu editor)      │
│                     │                     │
│                     │                     │
├─────────────────────┴─────────────────────┤
│              Terminal / Git                │
│            (Alt+d split)                  │
└───────────────────────────────────────────┘
```

---

## 4. NEOVIM (para cuando estés listo)

| Recurso | Descripción |
|---------|-------------|
| Typecraft — Neovim for Newbs — https://typecraft.dev/neovim-for-newbs | EL mejor curso para empezar desde cero. Gratis |
| From 0 to IDE — https://typecraft.dev/from-0-to-idea-with-neovim-part-1/ | Convertir Neovim en IDE completo |
| ThePrimeagen — Vim Fundamentals — https://theprimeagen.github.io/vim-fundamentals/ | Fundamentos de Vim/Neovim |
| vim-be-good — https://github.com/ThePrimeagen/vim-be-good | Plugin para practicar movimientos como un juego |
| Frontend Masters — https://frontendmasters.com/teachers/the-primeagen/ | Curso "0 to LSP: Neovim RC From Scratch" |

---

## 5. ORDEN DE APRENDIZAJE

### Semana 1: Solo Ghostty
- Abre Ghostty, úsalo como terminal normal
- Acostúmbrate al look, la velocidad, los keybindings de macOS (Cmd+T tab, Cmd+W cerrar)
- Lee los Ghostty Docs: https://ghostty.org/docs

### Semana 2: Ghostty + Zellij
- Escribe `zellij` en Ghostty para lanzarlo
- Aprende solo estos 5: Alt+v (split), Alt+d (split), Alt+hjkl (navegar), Alt+w (cerrar), Alt+t (tab)
- Ve los Zellij Screencasts: https://zellij.dev/screencasts/

### Semana 3+: Añade Claude Code
- Abre un split con Alt+v
- En un lado Claude Code, en el otro tu editor
- Lee el artículo de Daniel Miessler: https://danielmiessler.com/blog/claude-code-neovim-ghostty-integration

### Cuando quieras: Neovim
- No hay prisa. Empieza con Typecraft: https://typecraft.dev/neovim-for-newbs
- Instala vim-be-good para practicar movimientos
- Usa LazyVim como base (ya lo tienes configurado)

---

## 6. KEYBINDING PHILOSOPHY

Tres capas, cero conflictos:

```
Ctrl+Cmd  → Aerospace  (mueve VENTANAS entre workspaces)
Alt       → Zellij     (mueve PANELES dentro de Ghostty)
Neovim    → smart-splits.nvim (navegación seamless Neovim ↔ Zellij)
```

---

## 7. TU REPO DE CONFIGS

Todo está en: https://github.com/tete-cordobes/gentleman-dotfiles

Para instalar/actualizar:

```bash
cd ~/gentleman-dotfiles
git pull
bash install.sh
```

---

*Generado el 24 de marzo de 2026 — Gentleman Dots Stack Guide*
