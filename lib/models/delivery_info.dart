enum PaymentMethod { cashOnDelivery, libraryWallet }

class DeliveryInfo {
  final String street;
  final String city;
  final String note;
  final PaymentMethod paymentMethod;

  const DeliveryInfo({
    required this.street,
    required this.city,
    required this.note,
    required this.paymentMethod,
  });
}