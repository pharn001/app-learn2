part of 'office_bloc.dart';

sealed class OfficeEvent extends Equatable {
  const OfficeEvent();

  @override
  List<Object> get props => [];
}
class LoadProducts extends OfficeEvent {}
class AddProductEvent extends OfficeEvent{
  final String productName;

  AddProductEvent(this.productName);

  @override
  List<Object> get props => [productName];
}
class RemoveProductEvent extends OfficeEvent{
  final String productName;

  RemoveProductEvent(this.productName);

  @override
  List<Object> get props => [productName];
}
class ResetProductEvent extends OfficeEvent {
  final String productName;
  ResetProductEvent(this.productName);
  
  @override
  List<Object> get props => [productName];
}
class SearchProductEvent extends OfficeEvent {
  final String query;
  SearchProductEvent(this.query);
  
  @override
  List<Object> get props => [query];
}