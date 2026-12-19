# Zapret для FiveM и Rockstar Games Launcher

Игровые списки BeejuBL для Windows на базе [Flowseal 2.0.0](https://github.com/Flowseal/zapret-discord-youtube/releases/tag/2.0.0). Включены правила для FiveM, Cfx.re, Rockstar Games Launcher, AION 2 и PURPLE. Сохранены штатные профили Discord и YouTube.

**[Скачать полную сборку · ZIP](https://github.com/BeejuBL/zapret-beeju/releases/download/v2.0.0/Zapret-Games-2.0.0.zip)** · [Скачать только списки](https://github.com/BeejuBL/zapret-beeju/releases/download/v2.0.0/Zapret-Games-2.0.0-Lists.zip) · [Последний релиз](https://github.com/BeejuBL/zapret-beeju/releases/latest)

| Что установлено | Что скачать |
| --- | --- |
| Устанавливаю впервые | **Полная сборка** с программой, драйвером, 24 профилями и готовыми списками |
| Уже использую Flowseal 2.0.0 | **Только списки** и инструкция по их объединению со своими правилами |

> В разделе Releases выбирайте файлы из **Assets** с именем `Zapret-Games`. В автоматически созданных архивах **Source code** лежат только материалы для сборки.

## Как запустить

1. Распакуйте весь ZIP в постоянную папку без кириллицы в пути. Рядом с `service.bat` должны быть папки `bin`, `lists`, `lua` и `utils`.
2. Убедитесь, что другая копия Zapret не запущена. Для разовой проверки откройте `general (SIMPLE FAKE).bat` **от имени администратора** и оставьте окно открытым.
3. Войдите в Rockstar Games Launcher и запустите FiveM. Проверьте, загружается ли каталог серверов. Для AION 2 откройте PURPLE.

Если соединение нестабильно, закройте окно первого профиля и попробуйте `general (ALT4).bat`. Выбор зависит от провайдера. Скорость загрузки обновлений может отличаться у разных узлов CDN.

## Как включить автозапуск

Закройте окно ручного запуска. Откройте `service.bat` от имени администратора, выберите **1. Install Service**, затем номер напротив `general (SIMPLE FAKE).bat`. В **3. Check Status** проверьте состояние `RUNNING`. После установки не перемещайте папку.

Если служба уже установлена, пункт **1. Reinstall Service** заменит её профиль и путь. Сохраните свою конфигурацию перед заменой. Для удаления откройте **2. Remove Services**. Этот пункт также останавливает другие процессы winws и удаляет службы WinDivert, которые могут использоваться другими программами.

## Как обновить только списки

Сделайте копию папки `lists` в установленной версии 2.0.0. Распакуйте архив со списками в отдельную папку и объедините содержимое одноимённых файлов. Если своих правил нет, можно заменить оба файла целиком. Затем перезапустите службу `zapret` или окно выбранного профиля.

| Файл | Назначение |
| --- | --- |
| [list-general-user.txt](lists/list-general-user.txt) | Обработка доменов Cfx.re, FiveM, NC и сервера обновлений Rockstar |
| [list-exclude-user.txt](lists/list-exclude-user.txt) | Прямое соединение с сервисами Rockstar, порталом PURPLE и NC Update |

Все 24 профиля подключают оба списка. Правила охватывают поддомены. Если один домен есть в обоих файлах, сработает исключение.

## Проверка и происхождение файлов

[Контрольные суммы SHA-256](https://github.com/BeejuBL/zapret-beeju/releases/download/v2.0.0/SHA256.txt) · [Сборка из исходного релиза](BUILD.md) · [Лицензия](LICENSE.txt)

Чтобы проверить загрузку, в папке с архивами выполните в PowerShell `Get-FileHash .\Zapret-Games-2.0.0*.zip -Algorithm SHA256` и сравните результат с SHA256.txt.

Сборка сообщества BeejuBL. Программа, драйвер, BAT-файлы и Lua взяты без изменений из релиза Flowseal. Исходные проекты — [zapret2](https://github.com/bol-van/zapret2) и [WinDivert](https://github.com/basil00/WinDivert). Связи с издателями игр нет.
