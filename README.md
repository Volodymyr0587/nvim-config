# Neovim Configuration

Моя персональна конфігурація Neovim для Ubuntu 26.04 з орієнтацією на сучасну веброзробку, PHP, Laravel, JavaScript, TypeScript, Bash, HTML, CSS, Tailwind CSS, Git, Markdown та SQL.

Конфігурація побудована з нуля на Lua без використання готових Neovim-дистрибутивів (LazyVim, NvChad тощо).

Основні принципи:
- Модульна архітектура.
- Мінімалістичний, збалансований IDE-інтерфейс.
- Tokyo Night як основна тема.
- Lazy.nvim для керування плагінами.
- Native LSP для мовних серверів.
- Контроль версій через Git та GitHub.
- Ручне керування оновленнями.
- Відновлюваність конфігурації з резервної копії та GitHub.

---

## 1. Системне середовище

Поточне середовище розробки:

| Компонент | Версія / розташування |
|---|---|
| OS | Ubuntu 26.04 |
| Neovim | 0.11.6 |
| Neovim binary | `/usr/bin/nvim` |
| PHP | 8.5.13 |
| Node.js | 26.13.1 |
| npm | 12.2.3 |
| Composer | 2.11.1 |
| Git | 2.53.0 |
| Plugin manager | lazy.nvim |
| Colorscheme | Tokyo Night |
| Leader key | Space |

Для графічного запуску Neovim із файлового менеджера Node.js із NVM також має бути доступний у `PATH` графічної сесії. Для цього шлях до версії Node.js за замовчуванням додано в `~/.profile`. Після зміни `.profile` достатньо вийти з графічного сеансу та увійти знову.

Перевірка версій:

```bash
nvim --version
php --version
node --version
npm --version
composer --version
git --version
```

---

## 2. Розташування файлів Neovim

Важливо розрізняти конфігурацію самого Neovim, його системні файли, плагіни, кеш та тимчасові дані.

### 2.1. Основні каталоги

| Призначення | Шлях |
|---|---|
| Користувацька конфігурація | `~/.config/nvim/` |
| Головний файл | `~/.config/nvim/init.lua` |
| Lua-конфігурації | `~/.config/nvim/lua/` |
| Плагіни | `~/.local/share/nvim/lazy/` |
| Дані Neovim | `~/.local/share/nvim/` |
| Стан Neovim | `~/.local/state/nvim/` |
| Кеш Neovim | `~/.cache/nvim/` |
| Системний executable | `/usr/bin/nvim` |
| Системні runtime-файли | `/usr/share/nvim/runtime/` |

**Не плутати:**

- `~/.config/nvim/` — твої налаштування, які зберігаються в Git.
- `~/.local/share/nvim/` — плагіни та інші дані.
- `~/.local/state/nvim/` — історія та стан редактора.
- `~/.cache/nvim/` — тимчасові файли.
- `/usr/share/nvim/runtime/` — системні файли Neovim, які встановлюються через APT.

Не потрібно додавати системні файли, кеш або встановлені копії плагінів до Git-репозиторію.

### 2.2. Перевірка шляхів безпосередньо з Neovim

У Neovim:

```vim
:echo stdpath('config')
:echo stdpath('data')
:echo stdpath('state')
:echo stdpath('cache')
:echo stdpath('config') . '/init.lua'
```

Перевірка executable:

```vim
:echo exepath('nvim')
```

### 2.3. Структура конфігурації

```text
~/.config/nvim/
│
├── init.lua
├── lazy-lock.json
├── .gitignore
├── README.md
├── nvim-cheat-sheet-uk.md
├── LICENSE
│
├── lua/
│   ├── config/
│   │   ├── options.lua
│   │   ├── keymaps.lua
│   │   ├── autocmds.lua
│   │   └── lazy.lua
│   │
│   └── plugins/
│       ├── init.lua
│       ├── colorscheme.lua
│       ├── completion.lua
│       ├── lsp.lua
│       ├── lualine.lua
│       ├── neo-tree.lua
│       └── telescope.lua
│
└── after/
    └── ftplugin/
        ├── php.lua
        ├── javascript.lua
        ├── typescript.lua
        ├── sh.lua
        ├── html.lua
        ├── css.lua
        └── sql.lua
```

Це актуальна структура конфігурації. Налаштування LSP розміщені в `lua/plugins/lsp.lua`; окремого `lua/config/lsp.lua` у поточній структурі немає.

---

## 3. Архітектура конфігурації

### 3.1. init.lua

Головний файл, з якого починається завантаження Neovim.

Розташування:

```text
~/.config/nvim/init.lua
```

Його завдання:
- Завантаження основних налаштувань.
- Підключення keymaps.
- Підключення autocmds.
- Ініціалізація lazy.nvim.

### 3.2. lua/config/options.lua

Основні параметри редактора.

Реалізовані налаштування:

- Відображення номерів рядків.
- Відносна нумерація рядків.
- UTF-8.
- Відображення поточного рядка.
- Відступи за замовчуванням — 4 пробіли.
- Використання системного clipboard (`unnamedplus`).
- Збереження історії змін файлів (`undofile`).
- Використання swap-файлів.
- Налаштування пошуку.
- Налаштування розділення вікон.
- Налаштування згортання коду.

### 3.3. lua/config/keymaps.lua

Централізоване розташування власних комбінацій клавіш.

Leader та LocalLeader:

```lua
vim.g.mapleader = " "
vim.g.maplocalleader = " "
```

Основна клавіша для власних команд — Space.

### 3.4. lua/config/autocmds.lua

Автоматичні дії Neovim при певних подіях.

Тут розташовуються автокоманди, які керують поведінкою редактора під час відкриття, зміни або закриття файлів.

### 3.5. lua/config/lazy.lua

Ініціалізація менеджера плагінів lazy.nvim.

Основні принципи:
- Автоматичне завантаження lazy.nvim.
- Завантаження конфігурацій плагінів із `lua/plugins/`.
- Lazy loading.
- Вимкнений автоматичний пошук оновлень.
- Контроль версій через `lazy-lock.json`.

### 3.6. after/ftplugin/

Налаштування редактора залежно від типу відкритого файлу.

| Файл | Призначення |
|---|---|
| `php.lua` | PHP |
| `javascript.lua` | JavaScript |
| `typescript.lua` | TypeScript |
| `sh.lua` | Bash / Shell |
| `html.lua` | HTML |
| `css.lua` | CSS |
| `sql.lua` | SQL |

Це дозволяє встановлювати окремі параметри для різних мов програмування.

---

## 4. Встановлені та налаштовані компоненти

### 4.1. lazy.nvim

Репозиторій: https://github.com/folke/lazy.nvim

Менеджер плагінів Neovim.

Основні функції:
- Встановлення плагінів.
- Оновлення плагінів.
- Видалення плагінів.
- Керування залежностями.
- Lazy loading.
- Фіксація версій у `lazy-lock.json`.

Основна команда:

```vim
:Lazy
```

### 4.2. Tokyo Night

Репозиторій: https://github.com/folke/tokyonight.nvim

Використовується стиль:

```lua
style = "night"
```

Додаткові параметри:
- `transparent = false`
- Увімкнені terminal colors.
- Курсив для коментарів та ключових слів.
- Темні sidebars та floating windows.

Перевірка активної теми:

```vim
:lua print(vim.g.colors_name)
```

Очікуваний результат:

```text
tokyonight
```

Активний стиль — `tokyonight-night`.

### 4.3. Telescope

Репозиторій: https://github.com/nvim-telescope/telescope.nvim

Версія плагіна зафіксована тегом `0.1.8`.

Призначення:
- Пошук файлів.
- Пошук тексту.
- Перегляд відкритих буферів.
- Перегляд історії файлів.
- Пошук документації Neovim.

Плагін налаштований на ігнорування:

```text
node_modules/
vendor/
.git/
```

Для `live_grep` потрібен `ripgrep` (`rg`).

Встановлення:

```bash
sudo apt update
sudo apt install ripgrep
```

Перевірка:

```bash
rg --version
```

### 4.4. LSP

Основний файл:

```text
lua/plugins/lsp.lua
```

Використовуються:
- `mason-org/mason.nvim`
- `mason-org/mason-lspconfig.nvim`
- `neovim/nvim-lspconfig`

Використовується сучасний механізм Neovim 0.11:

```lua
vim.lsp.config()
vim.lsp.enable()
```

Мовні сервери, налаштовані через Mason:

| Language server | Призначення |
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

Усі дев'ять серверів були встановлені через Mason.

`sqls` не включений до поточної конфігурації: його встановлення потребувало Go, який ми вирішили не додавати до системи.

#### Bash LSP та ShellCheck

Для Bash використовується `bashls` (`bash-language-server`). Статичний аналіз shell-скриптів виконує окремий інструмент ShellCheck.

Поточний стан:
- ShellCheck встановлений через системний пакетний менеджер.
- Виконуваний файл: `/usr/bin/shellcheck`.
- Перевірена версія: `0.11.0`.
- `bashls` успішно передає діагностику ShellCheck до Neovim.
- Інтеграцію перевірено на діагностиці `SC2086` (неекранована змінна, яка може спричинити word splitting або globbing).

Перевірка встановлення:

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

Приклад `SC2086`:

```bash
# Не рекомендовано
echo $name

# Рекомендовано
echo "$name"
```

Основні команди:

```vim
:Mason
:LspInfo
:checkhealth vim.lsp
```

---

## 5. Комбінації клавіш

Усі комбінації нижче використовують Leader = Space.

### 5.1. Основні команди

| Комбінація | Дія |
|---|---|
| `Space + w` | Зберегти файл |
| `Space + q` | Закрити поточне вікно |
| `Space + Q` | Закрити всі вікна |
| `Space + h` | Очистити підсвічування пошуку |
| `Esc` | Очистити підсвічування пошуку |

### 5.2. Навігація між вікнами

| Комбінація | Дія |
|---|---|
| `Ctrl + h` | Перейти у вікно ліворуч |
| `Ctrl + j` | Перейти у вікно нижче |
| `Ctrl + k` | Перейти у вікно вище |
| `Ctrl + l` | Перейти у вікно праворуч |

### 5.3. Робота з розділенням вікон

| Комбінація | Дія |
|---|---|
| `Space + s + v` | Вертикальне розділення |
| `Space + s + h` | Горизонтальне розділення |
| `Space + s + e` | Вирівняти розміри вікон |
| `Space + s + x` | Закрити поточне розділення |

### 5.4. Робота з буферами

| Комбінація | Дія |
|---|---|
| `Shift + h` | Попередній буфер |
| `Shift + l` | Наступний буфер |
| `Space + b + d` | Закрити поточний буфер |

### 5.5. Пошук та прокручування

| Комбінація | Дія |
|---|---|
| `n` | Наступний результат пошуку з центруванням |
| `N` | Попередній результат пошуку з центруванням |
| `Ctrl + d` | Прокрутити вниз із центруванням |
| `Ctrl + u` | Прокрутити вгору із центруванням |

### 5.6. Робота з рядками

| Комбінація | Дія |
|---|---|
| `J` у Visual Mode | Перемістити виділені рядки вниз |
| `K` у Visual Mode | Перемістити виділені рядки вгору |

### 5.7. Terminal

| Комбінація | Дія |
|---|---|
| `Space + t + t` | Відкрити термінал |
| `Ctrl + \` | Вийти з Terminal Mode |
| `Esc` | Вийти з Terminal Mode |

### 5.8. Діагностика

| Комбінація | Дія |
|---|---|
| `Space + x + x` | Помістити діагностики поточного буфера у Location List |
| `[ d` | Перейти до попередньої діагностики |
| `] d` | Перейти до наступної діагностики |

Список діагностик поточного вікна можна відкрити командою `:lopen`.

### 5.9. Telescope

| Комбінація | Дія |
|---|---|
| `Space + f + f` | Пошук файлів |
| `Space + f + g` | Пошук тексту у файлах |
| `Space + f + b` | Пошук відкритих буферів |
| `Space + f + h` | Пошук документації Neovim |
| `Space + f + r` | Нещодавно відкриті файли |

Примітка: `Space + f + g` потребує встановленого `ripgrep`.

---

## 6. Основні команди Neovim

### 6.1. Пошук команд та документації

```vim
:help
:help options
:help keymaps
:map
:nmap
:imap
:vmap
```

Пошук усіх власних комбінацій:

```vim
:map <leader>
```

Перевірка конкретної комбінації:

```vim
:verbose nmap <Space>w
```

### 6.2. Керування буферами

```vim
:ls
:bnext
:bprevious
:bdelete
:buffers
```

### 6.3. Керування вікнами

```vim
:split
:vsplit
:close
:only
```

### 6.4. Перевірка конфігурації

```vim
:checkhealth
:messages
:scriptnames
:Lazy
:Mason
```

### 6.5. Перезавантаження конфігурації

Після зміни Lua-файлів можна перезавантажити окремий модуль:

```vim
:luafile %
```

Або повністю перезапустити Neovim:

```bash
nvim
```

Перезапуск рекомендований після змін у конфігурації плагінів та LSP.

---

## 7. Git та GitHub

Репозиторій:

```text
https://github.com/Volodymyr0587/nvim-config
```

Локальний репозиторій:

```text
~/.config/nvim/
```

### 7.1. Основні команди Git

Перейти до конфігурації:

```bash
cd ~/.config/nvim
```

Перевірити стан:

```bash
git status
```

Переглянути зміни:

```bash
git diff
```

Переглянути коротку статистику:

```bash
git diff --stat
```

Додати зміни:

```bash
git add .
```

Створити commit:

```bash
git commit -m "chore: update Neovim configuration"
```

Відправити зміни:

```bash
git push
```

Переглянути історію:

```bash
git log --oneline
```

### 7.2. Отримання змін

```bash
git pull --ff-only
```

Ця команда не створюватиме merge-коміт автоматично. Якщо локальна та віддалена історії розійшлися, операція зупиниться.

### 7.3. Перегляд конкретного commit

```bash
git show
```

Або:

```bash
git show COMMIT_HASH
```

### 7.4. Повернення змін

Скасувати commit через новий commit:

```bash
git revert COMMIT_HASH
```

Відновити окремий файл до останнього commit:

```bash
git restore lua/config/keymaps.lua
```

Увага: `git restore` відкидає незбережені зміни файлу.

---

## 8. Контроль версій плагінів

Файл:

```text
~/.config/nvim/lazy-lock.json
```

Цей файл фіксує конкретні версії встановлених плагінів.

Його потрібно зберігати в Git.

### Рекомендований порядок оновлення

1. Перевірити Git:

```bash
cd ~/.config/nvim
git status
```

2. Відкрити менеджер:

```vim
:Lazy
```

3. Переглянути доступні оновлення.

4. Запустити оновлення вручну:

```vim
:Lazy update
```

5. Перезапустити Neovim.

6. Перевірити працездатність конфігурації.

7. Переглянути зміни:

```bash
git diff -- lazy-lock.json
git status
```

8. Зберегти результат:

```bash
git add .
git commit -m "chore: update plugins"
git push
```

**Політика оновлень:** автоматичне оновлення плагінів без перевірки не використовується.

---

## 9. Рекомендовані правила Git

Для зрозумілої історії використовуємо окремі commits для різних типів змін.

| Тип зміни | Приклад commit |
|---|---|
| Нова функція | `feat: add PHP snippets` |
| Виправлення | `fix: correct LSP configuration` |
| Плагіни | `chore: update plugins` |
| Налаштування | `chore: update editor options` |
| Keymaps | `feat: add navigation keymaps` |
| Документація | `docs: update README` |
| Рефакторинг | `refactor: reorganize plugin configs` |

Не варто змішувати в одному commit оновлення плагінів, зміну LSP та нові комбінації клавіш.

---

## 10. Резервне копіювання

Початкова резервна копія Neovim створена перед налаштуванням.

Розташування:

```text
~/Documents/80_Backups/neovim/
```

Там зберігаються резервні копії попереднього стану конфігурації, даних, стану та кешу Neovim.

GitHub-репозиторій є додатковим рівнем резервування саме конфігураційних файлів.

Рекомендація: не видаляти початкову резервну копію після підключення GitHub.

---

## 11. Перевірка працездатності

Після змін у конфігурації рекомендовано виконати:

```bash
nvim --version
```

У Neovim:

```vim
:checkhealth
:Lazy
:Mason
:LspInfo
:messages
```

Перевірити:
- Чи завантажується конфігурація без помилок.
- Чи працює Tokyo Night.
- Чи запускаються плагіни.
- Чи підключається LSP.
- Чи працює `bashls` разом із ShellCheck для Bash-файлів.
- Чи працюють основні комбінації клавіш.
- Чи немає помилок у `:messages`.

---

## 12. Подальший розвиток конфігурації

Наступні етапи розвитку:

- [ ] PHP snippets.
- [ ] Laravel-specific snippets.
- [ ] PHP CS Fixer або Laravel Pint.
- [ ] Автоматичне форматування через conform.nvim.
- [ ] JavaScript / TypeScript formatting.
- [ ] Bash formatting.
- [ ] Tailwind CSS support.
- [ ] Markdown tooling.
- [ ] SQL tooling без обов'язкової залежності від Go.
- [ ] Покращення Git integration.
- [ ] Додаткова документація для плагінів.
- [ ] Скрипт `nvim-backup` для перевірки змін і підготовки commit.

Ці пункти є планом, а не підтвердженням уже реалізованих функцій.

---

## 13. Корисні посилання

- [Neovim Documentation](https://neovim.io/doc/)
- [Neovim GitHub](https://github.com/neovim/neovim)
- [lazy.nvim](https://github.com/folke/lazy.nvim)
- [Tokyo Night](https://github.com/folke/tokyonight.nvim)
- [Telescope](https://github.com/nvim-telescope/telescope.nvim)
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- [Mason](https://github.com/mason-org/mason.nvim)
- [Mason LSP Config](https://github.com/mason-org/mason-lspconfig.nvim)

---

## 14. License

[MIT License.](LICENSE)

---

**Maintained by:** Volodymyr0587

**Repository:** https://github.com/Volodymyr0587/nvim-config

**Platform:** Ubuntu 26.04

**Editor:** Neovim 0.11.6

**Configuration language:** Lua
