import '../models/product.dart';

const List<Product> kProducts = [
  Product(
    id: 'tp_corazon_pollo_perro',
    name: 'Corazón de Pollo Liofilizado',
    presentation: 'Envase • 100% Natural',
    proteinTag: 'CHICKEN HEARTS',
    category: PetCategory.dog,
    price: 26000,
    accentColorValue: 0xFF00A9B7, // Turquesa TruPet
    description:
        'Un solo ingrediente: corazón de pollo liofilizado rico en taurina y proteínas de alta digestibilidad. Sin aditivos ni conservantes.',
    reviews: [
      Review(
        id: 'r1',
        author: 'Camila R.',
        rating: 5,
        comment: 'A mi labrador le fascinan como premio en el paseo y no le caen pesados.',
        date: '12 Nov 2026',
      ),
      Review(
        id: 'r2',
        author: 'Andrés M.',
        rating: 5,
        comment: 'Excelente textura, se nota que es proteína real sin harina.',
        date: '03 Dic 2026',
      ),
    ],
  ),
  Product(
    id: 'tp_pulmon_res_perro',
    name: 'Pulmón de Res Liofilizado',
    presentation: 'Envase • Alto en Proteína',
    proteinTag: 'BEEF LUNG',
    category: PetCategory.dog,
    price: 26000,
    accentColorValue: 0xFFF26A1B, // Naranja TruPet
    description:
        'Snack crujiente y ligero de pulmón de res 100% natural, ideal para entrenamiento diario de perros de todas las razas.',
    reviews: [
      Review(
        id: 'r3',
        author: 'Laura P.',
        rating: 5,
        comment: 'Son livianos y fáciles de partir para entrenar trucos.',
        date: '18 Nov 2026',
      ),
    ],
  ),
  Product(
    id: 'tp_higado_res_perro',
    name: 'Hígado de Res Liofilizado',
    presentation: 'Envase • Vitaminas Naturales',
    proteinTag: 'BEEF LIVER',
    category: PetCategory.dog,
    price: 26000,
    accentColorValue: 0xFF6A2C91, // Morado TruPet
    description:
        'Fuente natural de vitamina A, hierro y proteínas esenciales. Liofilizado en frío para conservar todos sus nutrientes.',
    reviews: [
      Review(
        id: 'r4',
        author: 'Diego T.',
        rating: 5,
        comment: 'El olor natural vuelve loco a mi perro. Repetiré pedido seguro.',
        date: '09 Dic 2026',
      ),
    ],
  ),
  Product(
    id: 'tp_molleja_pavo_perro',
    name: 'Molleja de Pavo Liofilizada',
    presentation: 'Envase • Sin Aditivos',
    proteinTag: 'TURKEY GIZZARD',
    category: PetCategory.dog,
    price: 26000,
    accentColorValue: 0xFFE0218A, // Magenta TruPet
    description:
        'Molleja de pavo deshidratada en frío con textura irresistible y alto aporte proteico para complementar su alimentación.',
    reviews: [
      Review(
        id: 'r5',
        author: 'Valentina C.',
        rating: 4,
        comment: 'Muy buena opción para variar las proteínas de la semana.',
        date: '15 Dic 2026',
      ),
    ],
  ),
  Product(
    id: 'tp_salmon_gato',
    name: 'Salmón Liofilizado para Gatos',
    presentation: 'Envase • Omega 3 Natural',
    proteinTag: 'SALMON',
    category: PetCategory.cat,
    price: 29000,
    accentColorValue: 0xFFF06E5B, // Coral TruPet
    description:
        'Cubos de salmón real liofilizado ricos en Omega 3 y 6 para un pelaje brillante y piel saludable en gatos exigentes.',
    reviews: [
      Review(
        id: 'r6',
        author: 'Sofía G.',
        rating: 5,
        comment: 'Mi gata no acepta casi ningún premio, pero estos los devora.',
        date: '25 Nov 2026',
      ),
    ],
  ),
  Product(
    id: 'tp_pack_x5',
    name: 'Pack Snacks x5 TruPet',
    presentation: '5 Envases Surtidos',
    proteinTag: 'PACK AHORRO',
    category: PetCategory.cat,
    price: 115000,
    originalPrice: 130000,
    accentColorValue: 0xFF111111, // Negro editorial TruPet
    description:
        'La forma más práctica de probar las proteínas favoritas de TruPet con descuento especial y envío rápido.',
    reviews: [
      Review(
        id: 'r7',
        author: 'Mateo L.',
        rating: 5,
        comment: 'Sale mucho más económico el pack y dura todo el mes.',
        date: '20 Dic 2026',
      ),
    ],
  ),
];

Product? findProductById(String id) {
  for (final p in kProducts) {
    if (p.id == id) return p;
  }
  return null;
}

final List<PastOrder> kDefaultPastOrders = [
  PastOrder(
    id: 'TP-1042',
    date: '02 Dic 2026',
    frequency: 'Cada 30 días',
    status: 'Entregado',
    items: [
      CartItem(product: kProducts[0], quantity: 1),
      CartItem(product: kProducts[1], quantity: 2),
    ],
  ),
  PastOrder(
    id: 'TP-0988',
    date: '10 Nov 2026',
    frequency: 'Cada 45 días',
    status: 'Entregado',
    items: [
      CartItem(product: kProducts[4], quantity: 1),
      CartItem(product: kProducts[2], quantity: 1),
    ],
  ),
];