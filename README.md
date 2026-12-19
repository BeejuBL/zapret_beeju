<div align="center">

# zapret_beeju

**[Скачать ZIP для Windows](https://github.com/BeejuBL/zapret_beeju/releases/download/v2.0.0/zapret_beeju-2.0.0.zip)** · [Что изменилось](https://github.com/BeejuBL/zapret_beeju/releases/tag/v2.0.0) · [Все версии](https://github.com/BeejuBL/zapret_beeju/releases)

</div>

Сборка на базе [Flowseal 2.0.0](https://github.com/Flowseal/zapret-discord-youtube/releases/tag/2.0.0) с готовыми списками доменов. Все 24 профиля используют их автоматически.

## Меню `service.bat`

Распакуйте ZIP в постоянную папку и откройте `service.bat` от имени администратора. Для установки нажмите **1**, затем введите номер нужной стратегии. Через **3** проверьте, что служба запущена (`RUNNING`).

| № | Пункт меню | Что делает |
| ---: | --- | --- |
| 1 | **Install Service** | Устанавливает выбранную стратегию как службу Windows и запускает её. |
| 1 | **Reinstall Service** | Появляется вместо Install Service, если служба уже установлена. Позволяет сменить стратегию или применить новые настройки. |
| 2 | **Remove Services** | Останавливает процессы winws и winws2, удаляет службы Zapret и WinDivert. |
| 3 | **Check Status** | Показывает выбранную стратегию, состояние служб и процесса winws2. |
| 4 | **Game Filter** | Включает или отключает обработку игрового трафика. Позволяет выбрать TCP, UDP и диапазоны портов. |
| 5 | **IPSet Filter** | Переключает режим обработки по IP-адресам — отключено, все адреса или только адреса из списка. |
| 6 | **Auto-Update Check** | Включает или отключает автоматическую проверку обновлений Flowseal. |
| 7 | **YouTube WS** | Выбирает режим управления окном TCP для видеопотоков YouTube. |
| 8 | **Replace Active Fakes** | Меняет шаблоны UDP-пакетов для Discord и Game Filter. |
| 9 | **Update IPSet List** | Загружает свежий список IP-адресов из репозитория Flowseal. |
| 10 | **Update Hosts File** | Проверяет системный файл `hosts` и при необходимости открывает записи для ручного переноса. |
| 11 | **Check for Updates** | Вручную проверяет, доступна ли новая версия Flowseal. |
| 12 | **Run Diagnostics** | Проверяет системные настройки и ищет конфликты с другими программами. |
| 13 | **Run Tests** | Сравнивает стратегии на вашем подключении. Перед тестом нужно удалить установленную службу Zapret. |
| 0 | **Exit** | Закрывает меню. Установленная служба продолжает работать. |

Обновления **zapret_beeju** доступны в [Releases](https://github.com/BeejuBL/zapret_beeju/releases/latest). Пункты 6 и 11 проверяют версию Flowseal.

## Списки доменов

- [list-general-user.txt](lists/list-general-user.txt) — домены для обработки.
- [list-exclude-user.txt](lists/list-exclude-user.txt) — домены для прямого подключения.

Перед обновлением сохраните свои правила. Если вы меняли списки, объедините их с новыми и перезапустите службу.

[Исходный проект](https://github.com/Flowseal/zapret-discord-youtube) · [Лицензия](LICENSE.txt)
