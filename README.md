# Start Menu для KDE Plasma 6

Меню «Пуск» в стиле Windows 11: закреплённые плитки, список всех приложений с категориями и буквенным указателем, поиск, пользователь и кнопки питания.

Форк `flesheatingbug/elevenmenu` (база v1.9.0). Оригинальный автор — flesheatingbug; атрибуция сохранена в LICENSE.

## Название и идентификатор

- отображаемое имя: `Start Menu` («Меню запуска»);
- идентификатор пакета: `intaria.desktop-start-menu-widget`;
- каталог установки: `~/.local/share/plasma/plasmoids/intaria.desktop-start-menu-widget/`.

## Структура репозитория

- `package/` — пакет виджета: код `contents/ui/`, конфигурация `contents/config/main.xml`, иконки, `metadata.json`;
- `translate/` — шаблон `template.pot`, русский перевод `ru.po`, скрипты `scripts/get_messages.sh` и `scripts/build.sh`, собранные переводы лежат в `package/contents/locale/`.

## Установка

Из каталога репозитория:

```bash
kpackagetool6 --type Plasma/Applet -i package   # установка
kpackagetool6 --type Plasma/Applet -u package   # обновление
```

В составе os-config виджет ставится модулем `widgets/default/start-menu` (клавиша Meta) по тегу репозитория.

## Кастомизация

Настройки виджета: ПКМ по кнопке меню → «Настроить "Меню запуска"…». Значения по умолчанию можно переопределять, например:

- `icon`, `iconColor`, `iconSize` — иконка кнопки меню: имя из установленных тем (например `choice-round-symbolic`) или путь к файлу; пусто — иконка пакета `startmenu.png`;
- `buttonText` — текст кнопки;
- `hideWidget` — скрывать виджет в режиме редактирования панели;
- цвета: `useCustomColors` вместе с `backgroundColor`/`textColor`/`accentColor` — свои цвета (по умолчанию — цветовая схема Plasma);
- размеры меню `menuWidth`/`menuHeight`, закреплённые (`showPinned`, `pinnedColumns`, `pinnedRows`), поиск, состав футера и команды кнопок (`*Command`).

Личные настройки хранятся в конфиге плазмоида и могут отличаться от дефолтов пакета.

## Отличия от апстрима

- Убраны: секция Recommended, опция и пресет оформления Harbour, ручка изменения размера в углу, встроенный апдейтер, сайт и сборочные артефакты.
- Цвета: по умолчанию — цветовая схема Plasma; свои цвета задаются в настройках, захардкоженных пресетов тем больше нет.
- Перевод: русский, английский.

## Лицензия

GPL-2.0-or-later. Based on Eleven Menu by flesheatingbug.
