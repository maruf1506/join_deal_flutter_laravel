import '../constant.dart';

class Deal {
  final int id;
  final String title;
  final String description;
  final double price;
  final double dealPrice;
  final int requiredMembers;
  int joinedMembers;
  final String status;
  final String imageUrl;

  Deal({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.dealPrice,
    required this.requiredMembers,
    this.joinedMembers = 0,
    required this.status,
    required this.imageUrl,
  });

  factory Deal.fromJson(Map<String, dynamic> json) {
    return Deal(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: double.parse(json['price']),
      dealPrice: double.parse(json['deal_price']),
      requiredMembers: json['required_members'],
      joinedMembers: json['joined_members'] ?? 0,
      status: json['status'],
      imageUrl:json['image_url']
    );
  }
}
