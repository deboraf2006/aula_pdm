import 'package:aula01/features/chat/store/domain/entities/product.dart';
import 'package:aula01/features/chat/store/infra/data/product_repository.dart';
import 'package:aula01/features/chat/store/presentation/bloc/product_list_event.dart';
import 'package:aula01/features/chat/store/presentation/bloc/product_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  final ProductRepository productRepository = ProductRepository();
  List<Product> dados = [];
  bool ordemCrescente = true;

  ProductListBloc() : super(ProductListLoading()) {
    // Captura o evento de inicialização
    on<ProductListInitialize>((event, emit) async {
      //await Future.delayed(const Duration(seconds: 2));

      //
      try {
        dados = await productRepository.getAllProducts();
        //ordenando a lista por preço
        dados.sort(
          (a, b) => a.preco.compareTo(b.preco) * (ordemCrescente ? 1 : -1),
        );
        emit(ProductListSuccess(products: dados));
      } catch (e) {
        emit(ProductListFailure(msg: "Ops!Erro inesperado :("));
      }
    });
    //novo on pra product list change sort
    on<ProductListChangeSort>((event, emit) {
      try {
        ordemCrescente = !ordemCrescente;
        dados.sort(
          (a, b) => a.preco.compareTo(b.preco) * (ordemCrescente ? 1 : -1),
        );
        emit(ProductListSuccess(products: dados));
      } catch (e) {
        emit(ProductListFailure(msg: "Ops!Erro inesperado :("));
      }
    });
    // Dispara o evento de inicialização
    add(ProductListInitialize());
  }
}
