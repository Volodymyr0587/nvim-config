# Neovim Cheat Sheet

**Custom Configuration · Ubuntu 26.04 · Neovim 0.11.6**

Leader: `Space`  
LocalLeader: `Space`  
Colorscheme: Tokyo Night Night

---

## 1. Основні команди Neovim

### Файли та вікна

| Команда | Дія |
|---|---|
| `:e filename` | Відкрити файл |
| `:w` | Зберегти |
| `:wq` | Зберегти та закрити |
| `:q` | Закрити вікно |
| `:q!` | Закрити без збереження |
| `:qa` | Закрити всі вікна |
| `:qa!` | Закрити все без збереження |
| `:Ex` | Вбудований файловий менеджер |
| `:pwd` | Поточна директорія |
| `:cd path` | Змінити директорію |
| `:terminal` | Відкрити термінал |

### Навігація

| Клавіша | Дія |
|---|---|
| `h j k l` | Ліворуч, вниз, вгору, праворуч |
| `w` / `b` | Наступне / попереднє слово |
| `0` / `$` | Початок / кінець рядка |
| `^` | Перший непробільний символ |
| `gg` / `G` | Початок / кінець файлу |
| `%` | Парна дужка |
| `zz` | Центрувати рядок |
| `Ctrl+d` / `Ctrl+u` | Прокрутка вниз / вгору |

### Редагування

| Клавіша | Дія |
|---|---|
| `i` / `a` | Введення до / після курсора |
| `o` / `O` | Новий рядок нижче / вище |
| `x` | Видалити символ |
| `dd` | Видалити рядок |
| `yy` | Скопіювати рядок |
| `p` / `P` | Вставити після / перед |
| `u` | Скасувати дію |
| `Ctrl+r` | Повторити скасовану дію |
| `.` | Повторити останню зміну |
| `ciw` | Замінити слово |
| `diw` | Видалити слово |
| `J` | Об'єднати рядки |

### Пошук

| Клавіша / команда | Дія |
|---|---|
| `/word` | Пошук вперед |
| `?word` | Пошук назад |
| `n` / `N` | Наступний / попередній результат |
| `*` | Пошук слова під курсором |
| `:noh` | Очистити підсвічування |

---

## 2. Наші власні Keymaps

### Основні

| Комбінація | Дія |
|---|---|
| `Space + w` | Зберегти файл |
| `Space + q` | Закрити поточне вікно |
| `Space + Q` | Закрити Neovim |
| `Space + h` | Очистити пошук |

### Вікна та Splits

| Комбінація | Дія |
|---|---|
| `Ctrl + h` | Вікно ліворуч |
| `Ctrl + j` | Вікно нижче |
| `Ctrl + k` | Вікно вище |
| `Ctrl + l` | Вікно праворуч |
| `Space + sv` | Вертикальний Split |
| `Space + sh` | Горизонтальний Split |
| `Space + se` | Однаковий розмір Splits |
| `Space + sx` | Закрити Split |

### Buffers

| Комбінація | Дія |
|---|---|
| `Shift + h` | Попередній Buffer |
| `Shift + l` | Наступний Buffer |
| `Space + bd` | Закрити Buffer |

### Інші

| Комбінація | Дія |
|---|---|
| `Space + tt` | Відкрити Terminal внизу |
| `Esc` у Terminal mode | Вийти з Terminal mode |
| `Space + xx` | Список діагностики |
| `[d` | Попередня діагностика |
| `]d` | Наступна діагностика |
| `J` у Visual mode | Перемістити рядки вниз |
| `K` у Visual mode | Перемістити рядки вгору |

---

## 3. Lazy.nvim — плагіни

| Команда | Дія |
|---|---|
| `:Lazy` | Менеджер плагінів |
| `:Lazy sync` | Синхронізація |
| `:Lazy install` | Встановлення |
| `:Lazy update` | Оновлення |
| `:Lazy clean` | Видалення зайвих плагінів |
| `:Lazy check` | Перевірка оновлень |
| `:Lazy log` | Журнал змін |

---

## 4. Neo-tree — файловий менеджер

**Плагін:** `neo-tree.nvim`

| Комбінація | Дія |
|---|---|
| `Space + e` | Відкрити / закрити файловий менеджер |
| `Space + o` | Перейти у файловий менеджер |

Команди:

```vim
:Neotree toggle
:Neotree focus
```

Neo-tree використовується для перегляду проєктів, директорій і файлів.

---

## 5. Telescope — пошук

**Плагін:** `telescope.nvim`

| Комбінація | Дія |
|---|---|
| `Space + ff` | Пошук файлів |
| `Space + fg` | Пошук тексту в проєкті |
| `Space + fb` | Пошук відкритих Buffers |
| `Space + fh` | Пошук Help |
| `Space + fr` | Нещодавні файли |

Відповідні команди:

```vim
:Telescope find_files
:Telescope live_grep
:Telescope buffers
:Telescope help_tags
:Telescope oldfiles
```

**Важливо:** `live_grep` потребує встановленого `ripgrep` (`rg`).

У терміналі:

```bash
rg --version
```

---

## 6. Lualine — статусний рядок

**Плагін:** `lualine.nvim`

Відображає інформацію внизу Neovim:

- режим роботи;
- Git branch;
- Git diff;
- діагностику;
- назву файлу;
- кодування;
- формат файлу;
- тип файлу;
- позицію курсора;
- прогрес у файлі.

Окремих користувацьких команд для Lualine не налаштовано — він працює автоматично.

---

## 7. Mason — LSP-сервери

| Команда | Дія |
|---|---|
| `:Mason` | Менеджер LSP |
| `:MasonInstall name` | Встановити сервер |
| `:MasonUninstall name` | Видалити сервер |
| `:MasonUpdate` | Оновити пакети |
| `:MasonLog` | Журнал встановлення |

### Встановлені сервери

| Сервер | Технологія |
|---|---|
| `intelephense` | PHP |
| `ts_ls` | JavaScript / TypeScript |
| `bashls` | Bash |
| `html` | HTML |
| `cssls` | CSS |
| `tailwindcss` | Tailwind CSS |
| `lua_ls` | Lua |
| `jsonls` | JSON |
| `yamlls` | YAML |

SQL LSP `sqls` не встановлювали через залежність від Go.

---

## 8. LSP — навігація та рефакторинг

### Навігація

| Комбінація | Дія |
|---|---|
| `gd` | Перейти до визначення |
| `gr` | Знайти використання |
| `K` | Документація |
| `Ctrl+o` | Назад |
| `Ctrl+i` | Вперед |

### Рефакторинг

| Комбінація | Дія |
|---|---|
| `Space + rn` | Перейменувати символ |
| `Space + ca` | Code Actions |

### Діагностика

| Комбінація | Дія |
|---|---|
| `gl` | Діагностика поточного рядка |
| `[d` | Попередня помилка |
| `]d` | Наступна помилка |
| `Space + xx` | Список діагностики |

### Перевірка LSP

```vim
:checkhealth vim.lsp
```

```vim
:lua print(vim.inspect(vim.lsp.get_clients({bufnr=0})))
```

### Bash LSP та ShellCheck

- `bashls` — мовний сервер для Bash через `bash-language-server`.
- `shellcheck` — статичний аналізатор shell-скриптів.
- ShellCheck встановлений системно: `/usr/bin/shellcheck`.
- Перевірена версія: `0.11.0`.
- Діагностика ShellCheck передається в Neovim через `bashls`.

Перевірка в терміналі:

```bash
command -v shellcheck
shellcheck --version
shellcheck -s bash script.sh
```

Перевірка у Neovim:

```vim
:LspInfo
:lua print(vim.inspect(vim.lsp.get_clients({name="bashls"})))
:lua print(vim.inspect(vim.diagnostic.get(0)))
```

Приклад діагностики:

```text
SC2086: Double quote to prevent globbing and word splitting.
```

Виправлення типового випадку:

```bash
# Не рекомендовано
echo $name

# Рекомендовано
echo "$name"
```

У списку діагностик Neovim цей приклад відображався з кодом `SC2086` та рівнем `INFO` (severity 3). Рівень у Neovim визначається передачею діагностики через мовний сервер.

---

## 9. Completion — автодоповнення

**Плагіни:** `nvim-cmp`, `cmp-nvim-lsp`, `cmp-buffer`, `cmp-path`, `cmp_luasnip`.

| Комбінація | Дія |
|---|---|
| `Ctrl + Space` | Відкрити автодоповнення |
| `Ctrl + b` | Документація вгору |
| `Ctrl + f` | Документація вниз |
| `Ctrl + e` | Закрити меню |
| `Enter` | Підтвердити вибір |
| `Tab` | Наступна підказка |
| `Shift + Tab` | Попередня підказка |

### Джерела

- `nvim_lsp` — підказки LSP.
- `luasnip` — snippets.
- `path` — шляхи.
- `buffer` — слова з поточного буфера.

---

## 10. LuaSnip — Snippets

**Плагіни:** `LuaSnip`, `friendly-snippets`.

| Комбінація | Дія |
|---|---|
| `Tab` | Розгорнути snippet / наступне поле |
| `Shift + Tab` | Попереднє поле |

---

## 11. Terminal

| Команда | Дія |
|---|---|
| `:terminal` | Відкрити Terminal |
| `Space + tt` | Відкрити Terminal внизу |
| `Esc` | Вийти з Terminal mode |
| `:close` | Закрити вікно Terminal |

---

## 12. Перевірка конфігурації

### Версія

```vim
:version
```

### Тема

```vim
:lua print(vim.g.colors_name)
```

### Filetype

```vim
:set filetype?
```

### Робоча директорія

```vim
:pwd
```

### Плагіни

```vim
:Lazy
```

### Completion

```vim
:lua print(pcall(require, "cmp"))
```

### LuaSnip

```vim
:lua print(pcall(require, "luasnip"))
```

### Активні LSP-клієнти

```vim
:lua print(vim.inspect(vim.lsp.get_clients({bufnr=0})))
```

---

## 13. Структура конфігурації

```text
~/.config/nvim/
│
├── after/
│   └── ftplugin/
│       ├── css.lua
│       ├── html.lua
│       ├── javascript.lua
│       ├── php.lua
│       ├── sh.lua
│       ├── sql.lua
│       └── typescript.lua
│
├── lua/
│   ├── config/
│   │   ├── autocmds.lua
│   │   ├── keymaps.lua
│   │   ├── lazy.lua
│   │   └── options.lua
│   │
│   └── plugins/
│       ├── colorscheme.lua
│       ├── completion.lua
│       ├── init.lua
│       ├── lsp.lua
│       ├── lualine.lua
│       ├── neo-tree.lua
│       └── telescope.lua
│
├── init.lua
├── lazy-lock.json
├── README.md
├── nvim-cheat-sheet-uk.md
└── LICENSE
```

### Призначення директорій

| Файл / директорія | Призначення |
|---|---|
| `init.lua` | Точка входу |
| `config/options.lua` | Основні налаштування |
| `config/keymaps.lua` | Комбінації клавіш |
| `config/autocmds.lua` | Автоматичні події |
| `config/lazy.lua` | Менеджер плагінів |
| `plugins/lsp.lua` | Налаштування LSP, серверів і пов'язаних keymaps |
| `plugins/completion.lua` | Completion та LuaSnip |
| `plugins/` | Опис інших плагінів |
| `after/ftplugin/` | Налаштування окремих мов |
| `lazy-lock.json` | Зафіксовані версії плагінів |

---

## 14. Наступні етапи налаштування

Ще не включені до активних команд:

1. PHP / Laravel snippets.
2. PHP CS Fixer або Laravel Pint.
3. Форматування JavaScript, TypeScript, HTML та CSS.
4. Додаткові інструменти діагностики та linting.
5. Поліпшення інтеграції Git.

Ці можливості додаватимемо після встановлення та перевірки відповідних плагінів.

---

**Версія шпаргалки: 1.2**

Базується на фактичній структурі конфігурації Neovim користувача.

