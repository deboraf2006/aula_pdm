import 'package:aula01/features/chat/store/domain/entities/product.dart';
import 'package:aula01/features/chat/store/infra/data/product_repository.dart';
import 'package:aula01/features/chat/store/presentation/bloc/product_list_event.dart';
import 'package:aula01/features/chat/store/presentation/bloc/product_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  final ProductRepository productRepository;

  ProductListBloc(this.productRepository) : super(ProductListLoading()) {
    // Captura o evento de inicialização
    on<ProductListInitialize>((event, emit) async {
      await Future.delayed(const Duration(seconds: 5));
      
      //
      List<Product> dados = productRepository.getAllProducts();
      if (dados.isNotEmpty) {
        emit(ProductListSuccess(products: dados));
      } else {
        emit(ProductListFailure());
      }
    });

    // Dispara o evento de inicialização
    add(ProductListInitialize());
  }
}