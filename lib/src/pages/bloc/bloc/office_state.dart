part of 'office_bloc.dart';

sealed class OfficeState extends Equatable {
  const OfficeState();

  @override
  List<Object> get props => [];
}

final class OfficeInitial extends OfficeState {}

final class OfficeLoaded extends OfficeState {
  final List<Coffee> products;
  final String searchQuery;

  const OfficeLoaded({required this.products, this.searchQuery = ''});
  // คำนวณราคารวมของสินค้าในตะกร้า
  int get totalPrice =>
      products.fold(0, (sum, item) => sum + (item.price * item.qty));

  int get totalItems => products.fold(0, (sum, item) => sum + item.qty);

  List<Coffee> get filteredProducts {
    if (searchQuery.isEmpty) return products;
    return products.where((p) => p.name.contains(searchQuery)).toList();
  }

  // ສ້າງ state ໃໝ່ທີ່ມີການອັບເດດ
  OfficeState copyWith({List<Coffee>? products, String? searchQuery}) {
    return OfficeLoaded(
      products: products ?? this.products,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object> get props => [products, searchQuery];
}
