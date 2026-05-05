import 'package:equatable/equatable.dart';

class Coffee extends Equatable {
  final String name;
  final int price;
  final String image;
  final String desc;
  final int qty;

  const Coffee({
    required this.name,
    required this.price,
    required this.image,
    required this.desc,
    this.qty = 0,
  });

  // ใช้สำหรับ copy ข้อมูลเดิมแล้วเปลี่ยนแค่บางค่า (เช่น qty)
  Coffee copyWith({int? qty}) {
    return Coffee(
      name: name,
      price: price,
      image: image,
      desc: desc,
      qty: qty ?? this.qty,
    );
  }

  @override
  List<Object?> get props => [name, price, image, desc, qty];
}