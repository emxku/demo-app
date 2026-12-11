import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/model/frame_artwork.dart';
import '../model/product.dart';

final newProductsProvider = Provider<List<Product>>(
  (ref) => const [
    Product(
      id: 'caesar-shrimp-180',
      name: 'Салат Цезарь с креветками',
      weightGrams: 180,
      priceKopecks: 37000,
      image: FrameArtwork.caesar,
      producer: 'Волков Кемерово (ООО Волков)',
      nutrition: (energy: '126.9', fat: '6.4', protein: '13.1', carbs: '4.4'),
      description: 'Салат Цезарь с креветками. Подайте как холодную закуску.',
      compositionAndStorage:
          'креветка очищенная, соус Цезарь с йогуртом '
          '(йогурт греческий натуральный (молоко нормализованное, йогуртовая закваска), '
          'анчоусы консервированные (рыба (анчоус европейский), масло подсолнечное '
          'рафинированное дезодорированное, соль поваренная пищевая, смесь пряностей), '
          'каперсы маринованные (каперсы, вода питьевая, соль поваренная пищевая, уксус), '
          'соус соевый классический (вода питьевая, соевые бобы, пшеница, соль поваренная '
          'пищевая), горчица дижонская (вода питьевая, семена горчицы, уксус спиртовой, '
          'соль поваренная пищевая, регулятор кислотности (лимонная кислота)), чеснок '
          'свежий (паста), сахар белый), салат листовой айсберг, томаты черри, яйца '
          'перепелиные, руккола, салат листовой романо, сухарики из нута (нут, масло '
          'оливковое, соль поваренная пищевая, перец чёрный молотый, карри, паприка '
          'копчёная, чеснок измельчённый), сыр «Пармезан» (молоко нормализованное '
          'пастеризованное, заквасочная культура мезофильных и термофильных '
          'микроорганизмов, молокосвёртывающий фермент, соль поваренная пищевая), '
          'масло подсолнечное, перец апельсиновый.\n\n'
          'Срок годности: 2 суток\n'
          'Условия хранения: при температуре 2 °C',
    ),
    Product(
      id: 'chicken-thigh',
      name: 'Бедрышко цыплят-бройлеров',
      weightGrams: 800,
      priceKopecks: 23400,
      image: FrameArtwork.chickenThigh,
    ),
    Product(
      id: 'meatballs',
      name: 'Тефтели куриные с картофельным пюре',
      weightGrams: 250,
      priceKopecks: 19700,
      image: FrameArtwork.meatballs,
    ),
    Product(
      id: 'chicken-caesar',
      name: 'Салат Цезарь с курицей',
      weightGrams: 180,
      priceKopecks: 29700,
      image: FrameArtwork.chickenCaesar,
    ),
    Product(
      id: 'potatoes',
      name: 'Картофель запеченный',
      weightGrams: 100,
      priceKopecks: 10500,
      image: FrameArtwork.potatoes,
    ),
    Product(
      id: 'greek-salad',
      name: 'Салат Греческий',
      weightGrams: 200,
      priceKopecks: 23900,
      image: FrameArtwork.greekSalad,
    ),
    Product(
      id: 'donuts',
      name: 'Пончики творожные фритюр',
      weightGrams: 100,
      priceKopecks: 14900,
      image: FrameArtwork.donuts,
    ),
  ],
);

const heroProduct = Product(
  id: 'pasta',
  name: 'Паста с беконом',
  weightGrams: 300,
  priceKopecks: 37600,
  image: FrameArtwork.hero,
);
