import 'package:bookivia/models/cart_item.dart';
import 'package:bookivia/models/delivery_info.dart';

enum OrderStatus { preparing, shipped, received }

class OrderItem {
  final String bookId;
  final String title;
  final String coverUrl;
  final double price;
  final DateTime returnDate;
  final bool isPaid;

  const OrderItem({
    required this.bookId,
    required this.title,
    required this.coverUrl,
    required this.price,
    required this.returnDate,
    this.isPaid = false,
  });

  factory OrderItem.fromCartItem(CartItem item) => OrderItem(
        bookId: item.book.id,
        title: item.book.title,
        coverUrl: item.book.coverUrl,
        price: item.book.price,
        returnDate: item.returnDate,
      );

  Map<String, dynamic> toMap() => {
        'bookId': bookId,
        'title': title,
        'coverUrl': coverUrl,
        'price': price,
        'returnDate': returnDate.millisecondsSinceEpoch,
        'isPaid': isPaid,
      };

  factory OrderItem.fromMap(Map<String, dynamic> map) => OrderItem(
        bookId: map['bookId'] ?? '',
        title: map['title'] ?? '',
        coverUrl: map['coverUrl'] ?? '',
        price: (map['price'] ?? 0).toDouble(),
        isPaid: map['isPaid'] ?? false,
        returnDate:
            DateTime.fromMillisecondsSinceEpoch(map['returnDate'] as int),
      );
}

class Order {
  final String id;
  final String userId;
  final DateTime date;
  final double total;
  final OrderStatus status;
  final List<OrderItem> items;
  final String street;
  final String city;
  final String note;
  final PaymentMethod paymentMethod;
  final bool isPaid;

 const Order({
  required this.id,
  required this.userId,
  required this.date,
  required this.total,
  required this.status,
  required this.items,
  required this.street,
  required this.city,
  required this.note,
  required this.paymentMethod,
  this.isPaid = false, // ← بدل required
});

  // الطلبات الحالية = غير المستلمة، والأرشيف = المستلمة
  bool get isCurrent => status != OrderStatus.received;

  // رقم قصير للعرض: BK-A1B2C3
  String get displayId =>
      'BK-${(id.length >= 6 ? id.substring(0, 6) : id).toUpperCase()}';

 Order withId(String newId) => Order(
      id: newId,
      userId: userId,
      date: date,
      total: total,
      status: status,
      items: items,
      street: street,
      city: city,
      note: note,
      paymentMethod: paymentMethod,
      isPaid: isPaid, // ← ضيفها
    );

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'date': date.millisecondsSinceEpoch,
        'total': total,
        'status': status.name,
        'items': items.map((i) => i.toMap()).toList(),
        'street': street,
        'city': city,
        'note': note,
        'paymentMethod': paymentMethod.name,
        'isPaid': isPaid,
      };

  factory Order.fromMap(String id, Map<String, dynamic> map) => Order(
        id: id,
        userId: map['userId'] ?? '',
        date: DateTime.fromMillisecondsSinceEpoch(map['date'] as int),
        total: (map['total'] ?? 0).toDouble(),
        status: OrderStatus.values.firstWhere(
          (s) => s.name == map['status'],
          orElse: () => OrderStatus.preparing,
        ),
        items: (map['items'] as List? ?? [])
            .map((e) => OrderItem.fromMap(Map<String, dynamic>.from(e)))
            .toList(),
        street: map['street'] ?? '',
        city: map['city'] ?? '',
        note: map['note'] ?? '',
        paymentMethod: PaymentMethod.values.firstWhere(
          (p) => p.name == map['paymentMethod'],
          orElse: () => PaymentMethod.cashOnDelivery,
        ),
         isPaid: map['isPaid'] ?? false, // ← ضيفها
      );
}