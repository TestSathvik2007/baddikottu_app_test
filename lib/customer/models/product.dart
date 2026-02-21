class Product {
  final String name;
  final String price; // display price like '₹30/kg'
  final double priceValue; // numeric price used for cart
  final String image;

  Product({required this.name, required this.price, required this.priceValue, required this.image});

  static List<Product> sampleList() => [
    Product(name: 'Tomatoes', price: '₹40/kg', priceValue: 40, image: 'https://i.imgur.com/XO7sG6H.png'),
    Product(name: 'Potatoes', price: '₹25/kg', priceValue: 25, image: 'https://i.imgur.com/2z6P7VZ.png'),
    Product(name: 'Bananas', price: '₹40/dozen', priceValue: 40, image: 'https://i.imgur.com/dR7n8fJ.png'),
    Product(name: 'Apples', price: '₹120/kg', priceValue: 120, image: 'https://i.imgur.com/CfpZC1D.png'),
    Product(name: 'Onions', price: '₹50/kg', priceValue: 50, image: 'https://i.imgur.com/4AiXzf8.png'),
    Product(name: 'Milk', price: '₹55/l', priceValue: 55, image: 'https://i.imgur.com/1h7dR0O.png'),
  ];
}
