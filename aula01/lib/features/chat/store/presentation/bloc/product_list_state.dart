import 'package:aula01/features/chat/store/domain/entities/product.dart';
// classes dos estados da tela , carregamento
//tipo interface que ai ser manipulada em outros arquivos 

sealed class ProductListState {}

class ProductListLoading extends ProductListState {}
// extends herdar  

class ProductListSuccess extends ProductListState {
  final List <Product> products;
  ProductListSuccess ({required this.products});
}

class ProductListFailure extends ProductListState {
  final String msg;
  ProductListFailure({required this.msg});
  
}