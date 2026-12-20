# Рецепти: Омилени и нотификации

**Лука Милошев** | Индекс: **221116**

Лабораториска вежба 3 по предметот *Мобилни информациски системи*.
Надградба на апликацијата за рецепти од лабораториската 2
([TheMealDB](https://www.themealdb.com/api.php)).

## Нови функционалности

- **Омилени рецепти:** срце на секоја картичка со јадење и посебен екран со сите омилени.
- **Firebase:** проектот е поврзан со Firebase (`firebase_core`, `firebase_options.dart`).
- **Нотификации:** Firebase Cloud Messaging. Закажана кампања праќа секој ден во 17:08
  потсетник "Рецепт на денот". Допир на нотификацијата отвора рандом рецепт.

## Од претходната вежба

- Категории со пребарување, јадења по категорија во grid со пребарување
- Детален рецепт со слика, состојки, инструкции и YouTube линк
- Рандом рецепт преку копче во AppBar

## Структура

```
lib/
  models/     # Category, Meal, MealDetail
  services/   # ApiService, FavoritesService, NotificationService
  screens/    # categories, meals, meal detail, favorites
  widgets/    # CategoryCard, MealCard
```

## Стартување

```
flutter pub get
flutter run
```

Нотификациите се тестирани на Android уред (Pixel 9).
