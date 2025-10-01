import '../../../domain/entities/menu_item.dart';

abstract class CartEvent {}

class AddToCartEvent extends CartEvent {
  final MenuItem item;
  AddToCartEvent(this.item);
}

class RemoveFromCartEvent extends CartEvent {
  final MenuItem item;
  RemoveFromCartEvent(this.item);
}

class ClearCartEvent extends CartEvent {}