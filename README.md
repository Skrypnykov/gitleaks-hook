# Git Pre-Commit Hook з Gitleaks 🛡️

Автоматичний `pre-commit` хук для Git, який перевіряє підготовлені до коміту зміни на наявність паролів, API-ключів та токенів за допомогою [Gitleaks](https://github.com). Якщо у коді виявлено секрет, хук виводить повідомлення про помилку та блокує коміт.

## Основні можливості
* **Швидке встановлення в один рядок** за методом `curl | sh`.
* **Автоматичне встановлення Gitleaks** (v8.24.2) залежно від операційної системи (Linux, macOS, Windows) та архітектури процесора (`x64`, `arm64`), якщо утиліта не знайдена в системі.
* **Керування через Git Config** — можливість легко вмикати або вимикати перевірку для окремого репозиторію.

---

## Встановлення

Перейдіть у кореневу директорію вашого Git-репозиторію та виконайте команду:

```sh
curl -sSfL https://raw.githubusercontent.com/Skrypnykov/git-gitleaks-hook/main/install.sh | sh
```

Скрипт завантажить `pre-commit` у папку `.git/hooks/`, надасть йому права на виконання та активує перевірку через `git config`.

---

## Керування (Enable / Disable)

Керувати роботою хука можна за допомогою параметра `hooks.enable` у налаштуваннях Git:

* **Увімкнути перевірку (активується автоматично під час встановлення):**
  ```sh
  git config hooks.enable true
  ```

* **Вимкнути перевірку для поточного репозиторію:**
  ```sh
  git config hooks.enable false
  ```

* **Пропустити перевірку для одного конкретного коміту:**
  ```sh
  git commit -m "your commit message" --no-verify
  ```

---

## Перевірка роботи (на прикладі Telegram Bot Token)

Щоб переконатися, що хук працює коректно, виконайте наступні кроки в тестовому репозиторії:

1. **Створіть файл із тестовим токеном Telegram-бота:**
   ```sh
   echo 'BOT_TOKEN="7123456789:AAHdqTcvCH1vGWJxfSeofSAs0K5PALDsaw"' > .env
   ```

2. **Додайте файл до індексу та спробуйте зробити коміт:**
   ```sh
   git add .env
   git commit -m "Test telegram token"
   ```

3. **Очікуваний результат:**
   Під час першого запуску скрипт автоматично завантажить `gitleaks` у `.git/hooks/gitleaks-bin` (якщо він не встановлений глобально), просканує зміни, виявить витік (`telegram-bot-api-token`) та **відхилить коміт**:
   ```text
   running gitleaks
   Finding:     BOT_TOKEN="7123456789:AAHdqTcvCH1vGWJxfSeofSAs0K5PALDsaw"
   Secret:      7123456789:AAHdqTcvCH1vGWJxfSeofSAs0K5PALDsaw
   RuleID:      telegram-bot-api-token
   ...
   Error: secrets detected!
   Please remove secrets before committing.
   ```

4. **Очистьте тестові дані після перевірки:**
   ```sh
   git reset HEAD .env
   rm .env
   ```
