# Калина Малина

Структура Dart-кода по слоям FSD (Feature-Sliced Design).

```text
lib/
├── main.dart                               # Точка входа
├── app/
│   ├── app_theme.dart                      # Тема приложения
│   └── kalina_app.dart                     # Корневой виджет
├── pages/
│   ├── catalog/
│   │   └── catalog.dart                    # Каталог товаров
│   └── home/
│       ├── home.dart                       # Экспорт страницы
│       └── ui/
│           ├── home_page.dart              # Главный экран
│           ├── hero_stories.dart           # Баннеры, истории
│           └── home_product_search.dart    # Поиск товаров
├── widgets/
│   ├── cart/
│   │   ├── cart.dart                       # Экспорт панели
│   │   └── ui/
│   │       └── cart_sheet.dart             # Панель корзины
│   ├── product_grid/
│   │   └── product_grid.dart               # Сетка товаров
│   └── product_details/
│       ├── product_details.dart            # Экспорт карточки
│       └── ui/
│           └── product_details_sheet.dart   # Подробная карточка
├── features/
│   └── cart/
│       ├── cart.dart                       # Экспорт корзины
│       └── model/
│           └── cart_controller.dart        # Логика корзины
├── entities/
│   └── product/
│       ├── product.dart                    # Экспорт товара
│       ├── data/
│       │   └── new_products_provider.dart  # Список новинок
│       ├── model/
│       │   └── product.dart                # Модель товара
│       └── ui/
│           ├── product_card.dart           # Плитка товара
│           └── product_image.dart          # Фото товара
└── shared/
    ├── format/
    │   └── format_rubles.dart               # Формат цены
    ├── model/
    │   ├── frame_artwork.dart              # Фрагменты фреймов
    │   └── image_region.dart                # Координаты фрагмента
    ├── theme/
    │   └── app_colors.dart                  # Палитра приложения
    └── ui/
        ├── floating_actions.dart           # Нижние кнопки
        └── region_image.dart                # Отображение фрагмента
```
