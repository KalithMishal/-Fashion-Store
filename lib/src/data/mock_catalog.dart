import '../models/product.dart';

const kCategories = <String>[
  'All',
  'Watches',
  'Handbags',
  'Jewelry',
  'Fragrance',
  'Vault',
];

const kMockProducts = <Product>[
  Product(
    id: 'p001',
    name: 'Vanguard Heritage Chrono',
    category: 'Watches',
    price: 24500,
    imageAsset: 'assets/products/watch_vanguard.jpg',
    description:
        'Hand-crafted 18k yellow gold casing with a bespoke crocodile leather strap. Open-heart movement display.',
    rating: 4.9,
  ),
  Product(
    id: 'p002',
    name: 'Obsidian Index Automatic',
    category: 'Watches',
    price: 18900,
    imageAsset: 'assets/products/watch_obsidian.jpg',
    description:
        'Matte ceramic case with sapphire glass and a silent-sweep automatic movement. Engineered for quiet authority.',
    rating: 4.8,
  ),
  Product(
    id: 'p003',
    name: 'Noir Signature Carryall',
    category: 'Handbags',
    price: 4200,
    imageAsset: 'assets/products/bag_noir.jpg',
    description:
        'Italian calfskin leather with hand-painted edges and minimal hardware. A precision silhouette.',
    rating: 4.8,
  ),
  Product(
    id: 'p004',
    name: 'Auric Arc Earrings',
    category: 'Jewelry',
    price: 1600,
    imageAsset: 'assets/products/jewelry_auric.jpg',
    description:
        'Sculpted 18k arcs with a brushed-gold finish. Designed for low-light brilliance.',
    rating: 4.7,
  ),
  Product(
    id: 'p005',
    name: 'Obsidian Pure Extract',
    category: 'Fragrance',
    price: 850,
    imageAsset: 'assets/products/fragrance_obsidian.jpg',
    description:
        'A dark blend of oud wood, rare spices, and Bulgarian rose—sealed in a crystal flacon.',
    rating: 4.7,
  ),
  Product(
    id: 'p006',
    name: 'Vault: 1 of 1 Chronograph',
    category: 'Vault',
    price: 125000,
    imageAsset: 'assets/products/vault_chrono_1of1.jpg',
    description:
        'Restricted release. Individually numbered. Encrypted session access required.',
    rating: 5.0,
  ),
];

