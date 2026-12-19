<div align="center">

# zapret_beeju

**[Скачать ZIP для Windows](https://github.com/BeejuBL/zapret_beeju/releases/download/v2.0.0/zapret_beeju-2.0.0.zip)** · [Что изменилось](https://github.com/BeejuBL/zapret_beeju/releases/tag/v2.0.0) · [Все версии](https://github.com/BeejuBL/zapret_beeju/releases)

</div>

Сборка на базе [Flowseal 2.0.0](https://github.com/Flowseal/zapret-discord-youtube/releases/tag/2.0.0) с готовыми списками доменов. Все 24 профиля используют их автоматически.

## Быстрый запуск

1. Распакуйте ZIP в постоянную папку без кириллицы в пути.
2. Убедитесь, что другая копия Zapret не запущена.
3. Запустите `general (SIMPLE FAKE).bat` от имени администратора. Оставьте окно открытым.

Если соединение нестабильно, закройте окно и попробуйте `general (ALT4).bat`. Выбор профиля зависит от провайдера.

## Автозапуск Windows

Закройте окно ручного запуска и откройте `service.bat` от имени администратора.

| Действие | Пункт меню |
| --- | --- |
| Установить службу | **1. Install Service** → номер выбранного профиля |
| Сменить профиль | **1. Reinstall Service** → номер нового профиля |
| Проверить запуск | **3. Check Status** → статус `RUNNING` |

После установки оставьте папку на месте. Служба запускается вместе с Windows.

## Списки доменов

- [list-general-user.txt](lists/list-general-user.txt) — домены для обработки.
- [list-exclude-user.txt](lists/list-exclude-user.txt) — домены для прямого подключения.

Перед обновлением сохраните свои правила. Если вы меняли списки, объедините их с новыми и перезапустите профиль или службу.

[Исходный проект](https://github.com/Flowseal/zapret-discord-youtube) · [Лицензия](LICENSE.txt)
