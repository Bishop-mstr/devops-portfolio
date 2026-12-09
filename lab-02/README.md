# Лабораторна 2
## Завдання 1
<img width="502" height="662" alt="{52ADF3DC-FC16-4B8B-B1D0-4FCAAA60DF88}" src="https://github.com/user-attachments/assets/f5cc3439-8aa1-480e-b8d5-8e24fba3f15d" />
<img width="1897" height="2612" alt="зображення" src="https://github.com/user-attachments/assets/2067b217-8147-47e5-a24d-c867eb2e3d00" />


## Завдання 2
https://github.com/StanislavHst/team-devops-handbook/pull/5
<img width="1309" height="442" alt="{9CF66843-1A0E-48AF-8602-D60A5F747684}" src="https://github.com/user-attachments/assets/bbb52af8-c6c4-43ed-be05-c3e1704bea9a" />

## .gitignore

- `.env`: чутливі приватні дані (паролі, токени, ключі).
- `__pycache__/`: автоматично згенеровані файли байткоду Python, які не потрібні в репозиторії та можуть спричиняти конфлікти версій і ОС.
- `*.tar.gz` та `*.exe`: у Git публікується вихідний код, а не бінарні файли чи архіви.

## .editorconfig

У команді всі користуються різними ОС і різними редакторами коду, тому без спільних правил у кожного зберігаються різні відступи, кодування або переноси рядків. Через це виникають зайві конфлікти при злитті гілок, а bash-скрипти з Windows-переносами (`crlf`) ламаються в Linux. `.editorconfig` змушує редактор автоматично застосовувати однакові правила форматування ще до коміту.

- `root = true`: зупиняє пошук інших `.editorconfig` у вищих директоріях.
- `[*]`: загальні правила для всіх файлів:
  - `charset = utf-8`: єдине кодування, щоб кирилиця та спецсимволи відображалися однаково на Windows і Linux.
  - `end_of_line = lf`: єдиний формат перенесення рядків, щоб уникнути конфліктів між Windows (`crlf`) і Linux/macOS (`lf`) та не ламати shell-скрипти.
  - `insert_final_newline = true`: порожній рядок у кінці файлу, стандарт POSIX для коректної роботи консольних утиліт.
  - `trim_trailing_whitespace = true`: автоматично прибирає зайві пробіли в кінці рядків.
- `[*.sh]` (`indent_style = space`, `indent_size = 2`): пробіли замість табуляції, бо ширина таба відрізняється в різних редакторах; 2 пробіли для компактного відступу в shell-скриптах.
- `[*.py]` (`indent_style = space`, `indent_size = 4`): стандартні значення відступів для Python (PEP 8).
- `[*.md]` (`indent_style = space`, `indent_size = 2`): невеликий відступ для списків і структури в Markdown.

## Завдання 6
<img width="534" height="90" alt="{06AAE2D8-A6BB-4B36-A1F9-8719F532BDB3}" src="https://github.com/user-attachments/assets/e7576082-3c98-4fd1-8851-3a67fd833f3b" />
