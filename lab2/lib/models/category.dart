class Category {
  final String name;
  final String image;
  final String description;

  const Category(this.name, this.image, this.description);

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    json['strCategory'] as String,
    json['strCategoryThumb'] ?? '',
    (json['strCategoryDescription'] ?? '').toString().trim(),
  );

  String get title => _translations[name]?.$1 ?? name;
  String get summary => _translations[name]?.$2 ?? description;
  bool matches(String query) => [
    title,
    name,
  ].any((text) => text.toLowerCase().contains(query.trim().toLowerCase()));

  // API requests always use the original name. New categories fall back to English.
  static const _translations = {
    'Beef': ('Говедско', 'Сочни стекови, бургери и чорби со говедско месо.'),
    'Chicken': ('Пилешко', 'Од крцкави крилца до пилешко во кремаст сос.'),
    'Dessert': ('Десерти', 'Торти, колачи и слатки задоволства за секој ден.'),
    'Lamb': ('Јагнешко', 'Печено јагнешко и миризливи јадења со зачини.'),
    'Miscellaneous': (
      'Разно',
      'Необични комбинации и специјалитети од светот.',
    ),
    'Pasta': ('Тестенини', 'Шпагети, лазањи и паста со разновидни сосови.'),
    'Pork': ('Свинско', 'Ребра, кременадли и бавно печено свинско месо.'),
    'Seafood': (
      'Морски плодови',
      'Риба, ракчиња и школки за медитерански ручек.',
    ),
    'Side': ('Прилози', 'Салати и додатоци за главното јадење.'),
    'Starter': ('Предјадења', 'Мали залчиња за почеток на оброкот.'),
    'Vegan': ('Вегански', 'Оброци со состојки од растително потекло.'),
    'Vegetarian': (
      'Вегетаријански',
      'Јадења без месо со свеж зеленчук и житарки.',
    ),
    'Breakfast': ('Појадок', 'Слатки и солени идеи за почеток на денот.'),
    'Goat': ('Козјо месо', 'Традиционални јадења и чорби со козјо месо.'),
  };
}
