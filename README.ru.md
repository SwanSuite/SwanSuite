# SwanSuite

![Логотип SwanSuite](SwanSuite.png)

SwanSuite — набор библиотек Swift, в который входят SwanCore, SwanDevice, SwanGraph, SwanKeychain, SwanList, SwanListIndex, SwanTree и SwanUIKit. Подключите продукт `SwanSuite` к таргету и используйте `import SwanSuite`, чтобы получить доступ к библиотекам для вашей платформы.

[![Swift 6](https://img.shields.io/badge/Swift-6-F49124.svg)](https://www.swift.org/)
[![Swift Package Manager](https://img.shields.io/badge/Swift_Package_Manager-compatible-52B1F4.svg)](https://www.swift.org/documentation/package-manager/)
[![Platforms](https://img.shields.io/badge/platforms-macOS_%7C_iOS_%7C_tvOS_%7C_watchOS-52B1F4.svg)](#требования)
![Repository Size](https://img.shields.io/github/repo-size/SwanSuite/SwanSuite?color=lightgray)
[![GitHub release](https://img.shields.io/github/v/release/SwanSuite/SwanSuite?color=52B1F4)](https://github.com/SwanSuite/SwanSuite/releases)
[![English](https://img.shields.io/badge/Language-English-EBAC73.svg)](README.md)

## Требования

Swift 6.0 или новее.

| Платформа | Минимальная версия | Модули в дополнение к общему набору |
| --- | ---: | --- |
| iOS | 17 | SwanDevice, SwanUIKit |
| macOS | 14 | SwanDevice |
| tvOS | 17 | SwanDevice, SwanUIKit |
| watchOS | 9 | — |

В общий набор входят SwanCore, SwanGraph, SwanKeychain, SwanList, SwanListIndex и SwanTree. Для API каждого модуля действуют его собственные требования. Подключайте библиотеку напрямую, если вам нужен только этот модуль или его более низкие минимальные версии ОС.

## Подключение

Добавьте зависимость от пакета и подключите библиотечный продукт к таргету.

```swift
dependencies: [
    .package(url: "https://github.com/SwanSuite/SwanSuite", from: "1.0.0")
],
targets: [
    .target(
        name: "MyApp",
        dependencies: [.product(name: "SwanSuite", package: "SwanSuite")]
    )
]
```

В Xcode добавьте зависимость по адресу `https://github.com/SwanSuite/SwanSuite` и выберите продукт `SwanSuite`. Для локальной копии используйте `.package(path: "../SwanSuite")`.

## Использование

```swift
import SwanSuite

var routes = Graph<String>(direction: .undirected)
routes.addEdge(from: "Oslo", to: "Stockholm")
let version = CanonicalVersion(major: 1, minor: 2, patch: 0)
```

## Пакеты и документация

### SwanCore

[README](https://github.com/SwanSuite/SwanCore/blob/main/README.ru.md)

- Пустые значения и подстановки через `Emptiable` и `Blankable`, преобразования словарей, работа с Codable, соответствия ключей JSON и преобразования регистра. [Пустые значения](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/Emptiable.md) · [Словари](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/DictionaryRawRepresentable.md) · [Кодирование](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/Coding.md)
- Файловое хранилище и `UserDefaults`, эксклюзивные блокировки и блокировки чтения и записи, `Cache` с обработчиком вытеснения, слабые ссылки и коллекции. [Хранилище](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/Storage.md) · [Блокировки](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/Locking.md) · [Кэш](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/Cache.md) · [Слабые коллекции](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/WeakCollections.md)
- Проверка email, телефонов и ссылок. Локализация, метаданные бандла, сравнение, форматирование и разбор версий. [Валидация](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/DataValidation.md) · [Локализация](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/Localization.md) · [Метаданные бандла](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/BundleMetadata.md) · [Версии](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/ru/Version.md)

### SwanDevice

[README](https://github.com/SwanSuite/SwanDevice/blob/main/README.ru.md)

- Разрешения для медиатеки, камеры, микрофона и распознавания речи. Переход к настройкам конфиденциальности на macOS. [Разрешения](https://github.com/SwanSuite/SwanDevice/blob/main/README.ru.md#разрешения)
- Выбор изображений из медиатеки или камеры на iOS. Одиночный и множественный выбор зависят от источника. Запись звука с микрофона и распознавание речи на iOS и macOS. [Выбор изображений](https://github.com/SwanSuite/SwanDevice/blob/main/README.ru.md#выбор-изображений-на-ios) · [Демо](https://github.com/SwanSuite/SwanDevice/blob/main/README.ru.md#демо-imagepicker) · [Распознавание речи](https://github.com/SwanSuite/SwanDevice/blob/main/README.ru.md#распознавание-речи-на-ios-и-macos)

### SwanGraph

[README](https://github.com/SwanSuite/SwanGraph/blob/main/README.ru.md)

- Ориентированные и неориентированные графы с весами рёбер или без них. Добавление и удаление узлов и рёбер, поиск соседей, обход в ширину и глубину, кратчайшие пути по числу рёбер или сумме весов. [Путь без весов](https://github.com/SwanSuite/SwanGraph/blob/main/README.ru.md#путь-без-весов) · [Обход](https://github.com/SwanSuite/SwanGraph/blob/main/README.ru.md#обход-графа) · [Путь с весами](https://github.com/SwanSuite/SwanGraph/blob/main/README.ru.md#кратчайший-путь-с-весами)

### SwanKeychain

[README](https://github.com/SwanSuite/SwanKeychain/blob/main/README.ru.md)

- Асинхронная работа с Keychain для паролей, байтов, JSON и моделей SwanCore `Storable`. Настройка доступности записей, групп Keychain Sharing и синхронизации через iCloud на поддерживаемых платформах. [Использование](https://github.com/SwanSuite/SwanKeychain/blob/main/README.ru.md#использование) · [Доступ и синхронизация](https://github.com/SwanSuite/SwanKeychain/blob/main/README.ru.md#доступ-и-синхронизация) · [Демо iCloud](https://github.com/SwanSuite/SwanKeychain/blob/main/Demo/README.ru.md)

### SwanList

[README](https://github.com/SwanSuite/SwanList/blob/main/README.ru.md)

- Односвязные и двусвязные списки для очередей, стеков и деков, включая списки со слабыми ссылками на элементы. Вставка и удаление с обоих концов или рядом с известным элементом, курсор, обход под блокировкой чтения или с вызовами вне блокировки, наблюдение за изменениями, сортировка и фильтрация. [Операции со списком](https://github.com/SwanSuite/SwanList/blob/main/README.ru.md#операции-со-списком) · [Обход](https://github.com/SwanSuite/SwanList/blob/main/README.ru.md#обход) · [Наблюдение](https://github.com/SwanSuite/SwanList/blob/main/README.ru.md#наблюдение-за-изменениями) · [Производительность](https://github.com/SwanSuite/SwanList/blob/main/README.ru.md#производительность)

### SwanListIndex

[README](https://github.com/SwanSuite/SwanListIndex/blob/main/README.ru.md)

- Несколько индексов для существующего SwanList. Поиск по точному ключу с поддержкой дубликатов, поиск по префиксу строки и нормализация ключей. Индексы обновляются при добавлении, удалении и редактировании элементов через API списка. [Точные ключи](https://github.com/SwanSuite/SwanListIndex/blob/main/README.ru.md#индекс-для-существующего-списка) · [Префиксы](https://github.com/SwanSuite/SwanListIndex/blob/main/README.ru.md#поиск-по-префиксу)

### SwanTree

[README](https://github.com/SwanSuite/SwanTree/blob/main/README.ru.md)

- Упорядоченное хранилище ключей и значений в дереве двоичного поиска с синхронизированными обновлениями и обходом по порядку. Поддерживаются AVL-деревья, красно-чёрные деревья, scapegoat-балансировка, деревья без балансировки и пользовательские стратегии. Обобщённое префиксное дерево поддерживает поиск по префиксу. [Обзор](https://github.com/SwanSuite/SwanTree/blob/main/README.ru.md#обзор) · [Префиксное дерево](https://github.com/SwanSuite/SwanTree/blob/main/README.ru.md#префиксный-поиск-через-trie) · [Балансировка](https://github.com/SwanSuite/SwanTree/blob/main/README.ru.md#стратегии-балансировки) · [Своя стратегия](https://github.com/SwanSuite/SwanTree/blob/main/README.ru.md#своя-стратегия)

### SwanUIKit

[README](https://github.com/SwanSuite/SwanUIKit/blob/main/README.ru.md)

- Цепочки настройки UIKit и Auto Layout, UIAppearance, отступы, обрезка и выборочное скругление углов, работа с цветами и адаптивные тени с расширением контура.
- Масштабирование изображений, заливка фона, кэш одноцветных образцов, локализованные алерты, замена корневого контроллера и настройка переходов между вкладками. На iOS доступны свайпы от края экрана. [Руководство](https://github.com/SwanSuite/SwanUIKit/blob/main/Documentation/ru/Guide.md) · [Демо](https://github.com/SwanSuite/SwanUIKit/blob/main/README.ru.md#демо)

## Работа с workspace

`SwanSuite.xcworkspace` открывает локальные копии отдельных пакетов. Выполните в корне workspace следующую команду.

```sh
for package in SwanCore SwanDevice SwanGraph SwanKeychain SwanList SwanListIndex SwanTree SwanUIKit; do
    git clone "https://github.com/SwanSuite/${package}.git"
done
```

В Xcode выберите схему нужного пакета. Для пакетов с поддержкой macOS тесты можно запустить напрямую, например `swift test --package-path SwanCore`.
