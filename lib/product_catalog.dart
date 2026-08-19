
class Product {
  final String name;
  final double price;
  final String rating;
  final String imageUrl;
  final String category;

  const Product({
    required this.name,
    required this.price,
    required this.rating,
    required this.imageUrl,
    required this.category,
  });
}

const List<Product> mockProducts = [
  Product(
    name: 'Crated hay t-shirt',
    price: 320.0,
    rating: '4.5(Reviews)',
    imageUrl: 'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?q=80&w=300&auto=format&fit=crop',
    category: 'Shirt',
  ),
  Product(
    name: "White Men's Hoodies",
    price: 320.0,
    rating: '4.5(Reviews)',
    imageUrl: 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?q=80&w=300&auto=format&fit=crop',
    category: 'Hoodie',
  ),
  Product(
    name: 'Black Casual T-Shirt',
    price: 320.0,
    rating: '4.5(Reviews)',
    imageUrl: 'https://images.unsplash.com/photo-1618354691373-d851c5c3a990?q=80&w=300&auto=format&fit=crop',
    category: 'Shirt',
  ),
  Product(
    name: 'Blue Jeans Jacket',
    price: 550.0,
    rating: '4.5(Reviews)',
    imageUrl: 'https://images.unsplash.com/photo-1576995853123-5a10305d93c0?q=80&w=300&auto=format&fit=crop',
    category: 'Pant',
  ),
  Product(
    name: 'Classic Casual Sneakers',
    price: 899.0,
    rating: '4.7(Reviews)',
    imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?q=80&w=300&auto=format&fit=crop',
    category: 'Shoes',
  ),
  Product(
    name: 'Classic Slim Fit Chinos',
    price: 650.0,
    rating: '4.3(Reviews)',
    imageUrl: 'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?q=80&w=300&auto=format&fit=crop',
    category: 'Pant',
  ),
  Product(
    name: 'Warm Winter Sweater',
    price: 799.0,
    rating: '4.6(Reviews)',
    imageUrl: 'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?q=80&w=300&auto=format&fit=crop',
    category: 'Sweater',
  ),
];
