# SwanSuite

![Логотип SwanSuite](SwanSuite.png)

[![English](https://img.shields.io/badge/Language-English-EBAC73.svg)](README.md)

SwanSuite — рабочая область Xcode и опциональный Swift-пакет, который подключает перечисленные ниже библиотеки одним импортом. Любую библиотеку можно также подключить напрямую из её репозитория.

## Подключение

В Xcode добавьте зависимость по адресу `https://github.com/SwanSuite/SwanSuite` и выберите продукт `SwanSuite`. В SwiftPM добавьте зависимость ниже и подключите `.product(name: "SwanSuite", package: "SwanSuite")` к таргету.

```swift
.package(url: "https://github.com/SwanSuite/SwanSuite", from: "2.0.0")
```

В исходном коде используйте `import SwanSuite`.

## Поддержка платформ

Требуется Swift 6. На всех платформах доступны SwanCore, Sgraphs, LinkedList, LinkedListIndex, Strees и Sweecrets.

| Платформа | Минимальная версия | Дополнительные модули |
| --- | ---: | --- |
| macOS | 14 | Swaccess, Sweech |
| iOS | 17 | Swaccess, Swicture, Sweech, Swuite |
| tvOS | 17 | Swaccess, Swuite |
| watchOS | 9 | — |

## Переход с 1.0.0

Обновите требование к версии пакета до 2.0.0 и сохраните `import SwanSuite`. Если вы также импортируете отдельные модули или указываете имена модулей перед типами, обновите эти имена.

| Прежний модуль | Текущий модуль |
| --- | --- |
| SwanGraph | Sgraphs |
| SwanList | LinkedList |
| SwanListIndex | LinkedListIndex |
| SwanTree | Strees |
| SwanKeychain | Sweecrets |
| SwanUIKit | Swuite |
| SwanDevice | Swaccess, Swicture, Sweech |

## Пакеты и документация

### SwanCore

[README](https://github.com/SwanSuite/SwanCore/blob/main/README.ru.md)

- Пустые значения и подстановки через `Emptiable` и `Blankable`, преобразования словарей, работа с Codable, соответствия ключей JSON и преобразования регистра. [Пустые значения](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/Emptiable.md) · [Словари](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/DictionaryRawRepresentable.md) · [Кодирование](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/Coding.md)
- Файловое хранилище и `UserDefaults`, эксклюзивные блокировки и блокировки чтения и записи, `Cache` с обработчиком вытеснения, слабые ссылки и коллекции. [Хранилище](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/Storage.md) · [Блокировки](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/Locking.md) · [Кэш](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/Cache.md) · [Слабые коллекции](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/WeakCollections.md)
- Проверка email, телефонов и ссылок. Локализация, метаданные бандла, сравнение, форматирование и разбор версий. [Валидация](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/DataValidation.md) · [Локализация](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/Localization.md) · [Метаданные бандла](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/BundleMetadata.md) · [Версии](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/Version.md)

### Swaccess

Запрашивайте разрешения для камеры, микрофона, фототеки и распознавания речи и открывайте системные настройки. [README](https://github.com/SwanSuite/Swaccess/blob/main/README.ru.md)

### Swicture

Выбирайте фото из медиатеки и снимайте на камеру в iOS. [README](https://github.com/SwanSuite/Swicture/blob/main/README.ru.md)

### Sweech

Записывайте и транскрибируйте звук с микрофона в iOS и macOS. [README](https://github.com/SwanSuite/Sweech/blob/main/README.ru.md)

### Sgraphs

[README](https://github.com/SwanSuite/Sgraphs/blob/main/README.ru.md)

- Ориентированные и неориентированные графы с весами рёбер или без них. Добавление и удаление узлов и рёбер, поиск соседей, обход в ширину и глубину, кратчайшие пути по числу рёбер или сумме весов. [Путь без весов](https://github.com/SwanSuite/Sgraphs/blob/main/README.ru.md#путь-без-весов) · [Обход](https://github.com/SwanSuite/Sgraphs/blob/main/README.ru.md#обход-графа) · [Путь с весами](https://github.com/SwanSuite/Sgraphs/blob/main/README.ru.md#кратчайший-путь-с-весами)

### Sweecrets

[README](https://github.com/SwanSuite/Sweecrets/blob/main/README.ru.md)

- Асинхронная работа с Keychain для паролей, байтов, JSON и моделей SwanCore `Storable`. Настройка доступности записей, групп Keychain Sharing и синхронизации через iCloud на поддерживаемых платформах. [Использование](https://github.com/SwanSuite/Sweecrets/blob/main/README.ru.md#использование) · [Доступ и синхронизация](https://github.com/SwanSuite/Sweecrets/blob/main/README.ru.md#доступ-и-синхронизация) · [Демо iCloud](https://github.com/SwanSuite/Sweecrets/blob/main/Demo/README.ru.md)

### LinkedList

[README](https://github.com/SwanSuite/LinkedList/blob/main/README.ru.md)

- Односвязные и двусвязные списки для очередей, стеков и деков, включая списки со слабыми ссылками на элементы. Вставка и удаление с обоих концов или рядом с известным элементом, курсор, обход под блокировкой чтения или с вызовами вне блокировки, наблюдение за изменениями, сортировка и фильтрация. [Операции со списком](https://github.com/SwanSuite/LinkedList/blob/main/README.ru.md#операции-со-списком) · [Обход](https://github.com/SwanSuite/LinkedList/blob/main/README.ru.md#обход) · [Наблюдение](https://github.com/SwanSuite/LinkedList/blob/main/README.ru.md#наблюдение-за-изменениями) · [Производительность](https://github.com/SwanSuite/LinkedList/blob/main/README.ru.md#производительность)

### LinkedListIndex

[README](https://github.com/SwanSuite/LinkedListIndex/blob/main/README.ru.md)

- Несколько индексов для существующего LinkedList. Поиск по точному ключу с поддержкой дубликатов, поиск по префиксу строки и нормализация ключей. Индексы обновляются при добавлении, удалении и редактировании элементов через API списка. [Точные ключи](https://github.com/SwanSuite/LinkedListIndex/blob/main/README.ru.md#индекс-для-существующего-списка) · [Префиксы](https://github.com/SwanSuite/LinkedListIndex/blob/main/README.ru.md#поиск-по-префиксу)

### Strees

[README](https://github.com/SwanSuite/Strees/blob/main/README.ru.md)

- Упорядоченное хранилище ключей и значений в дереве двоичного поиска с синхронизированными обновлениями и обходом по порядку. Поддерживаются AVL-деревья, красно-чёрные деревья, scapegoat-балансировка, деревья без балансировки и пользовательские стратегии. Обобщённое префиксное дерево поддерживает поиск по префиксу. [Обзор](https://github.com/SwanSuite/Strees/blob/main/README.ru.md#обзор) · [Префиксное дерево](https://github.com/SwanSuite/Strees/blob/main/README.ru.md#префиксный-поиск-через-trie) · [Балансировка](https://github.com/SwanSuite/Strees/blob/main/README.ru.md#стратегии-балансировки) · [Своя стратегия](https://github.com/SwanSuite/Strees/blob/main/README.ru.md#своя-стратегия)

### Swuite

[README](https://github.com/SwanSuite/Swuite/blob/main/README.ru.md)

- Цепочки настройки UIKit и Auto Layout, UIAppearance, отступы, обрезка и выборочное скругление углов, работа с цветами и адаптивные тени с расширением контура.
- Масштабирование изображений, заливка фона, кэш одноцветных образцов, локализованные алерты, замена корневого контроллера и настройка переходов между вкладками. На iOS доступны свайпы от края экрана. [Руководство](https://github.com/SwanSuite/Swuite/blob/main/Documentation/ru/Guide.md) · [Демо](https://github.com/SwanSuite/Swuite/blob/main/README.ru.md#демо)

## Работа с workspace

`SwanSuite.xcworkspace` открывает локальные копии отдельных пакетов. Выполните в корне workspace следующую команду.

```sh
for package in SwanCore Swaccess Swicture Sweech Sgraphs Sweecrets LinkedList LinkedListIndex Strees Swuite; do
    git clone "https://github.com/SwanSuite/${package}.git"
done
```

В Xcode выберите схему нужного пакета. Для пакетов с поддержкой macOS тесты можно запустить напрямую, например `swift test --package-path SwanCore`.
