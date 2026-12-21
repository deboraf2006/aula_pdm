
sealed class ProductListEvent {}

class ProductListInitialize extends ProductListEvent {}
class ProductListChangeSort extends ProductListEvent {}


class ProductListSearch extends ProductListEvent {
  final String text;
  ProductListSearch({ required this.text}); 
}