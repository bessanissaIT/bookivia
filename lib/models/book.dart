class Book {
  final String id;
  final String title;
  final String category;
  final String author;
  final int quantity;
  final double price;
  final String description;
  final String coverUrl;

  const Book({
    required this.id,
    required this.title,
    required this.category,
    required this.author,
    required this.quantity,
    required this.price,
    required this.description,
    required this.coverUrl,
  });

  // بتحول بيانات Firestore (Map) لكتاب
  factory Book.fromMap(String id, Map<String, dynamic> data) {
    return Book(
      id: id,
      title: data['title'] ?? '',
      category: data['category'] ?? '',
      author: data['author'] ?? '',
      quantity: (data['quantity'] ?? 0).toInt(),
      price: (data['price'] ?? 0).toDouble(),
      description: data['description'] ?? '',
      coverUrl: data['coverUrl'] ?? '',
    );
  }
  Map<String, dynamic> toMap() => {
      'title': title,
      'category': category,
      'author': author,
      'quantity': quantity,
      'price': price,
      'description': description,
      'coverUrl': coverUrl,
    };
}