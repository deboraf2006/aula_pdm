import 'package:aula01/features/chat/store/domain/entities/product.dart';
import 'package:aula01/features/chat/store/infra/data/product_repository.dart';
import 'package:aula01/features/chat/store/presentation/bloc/product_list_bloc.dart';
import 'package:aula01/features/chat/store/presentation/bloc/product_list_event.dart';
import 'package:aula01/features/chat/store/presentation/bloc/product_list_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductListPage extends StatelessWidget {
   final TextEditingController ctrl = TextEditingController();
   ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => ProductListBloc(),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(56),
          child: BlocBuilder<ProductListBloc, ProductListState>(
            builder: (context, state) => AppBar(
              title: Text('Catalogo de produtos'),
              actions: state is ProductListSuccess
                  ? [
                      IconButton(
                        onPressed: () => context.read<ProductListBloc>().add(
                          ProductListChangeSort(),
                        ),
                        icon: Icon(Icons.sort),
                      ),
                    ]
                  : [],
              backgroundColor: const Color.fromARGB(255, 44, 7, 102),
              foregroundColor: const Color.fromARGB(255, 243, 237, 255),
            ),
          ),
        ),

        body: BlocBuilder<ProductListBloc, ProductListState>(
          builder: (context, state) {
            if (state is ProductListSuccess) {
              return Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SearchBar(
              controller: ctrl,
              autoFocus: true,
              hintText: 'Pesquisar...',
              trailing: [
                IconButton(
                  onPressed: () {
                    ctrl.clear();
                    context.read<ProductListBloc>().add(
                      ProductListSearch(text: ''),
                    );
                  },
                  icon: const Icon(Icons.cancel),
                ),
              ],
              onChanged: (value) => context.read<ProductListBloc>().add(
                ProductListSearch(text: value),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: state.products.length,
              itemBuilder: (BuildContext context, int i) {
                Product product = state.products[i];

                return ListTile(
                  title: Text(product.nome),
                  subtitle: Text(product.categoria),
                  leading: Image.network(product.url),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text('  ${product.preco}'),
                      Text('  ${product.avaliacao}'),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      );
    }
            






            if (state is ProductListFailure) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Center(child: Text(state.msg))],
              );
            }

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Center(child: CircularProgressIndicator())],
            );
          },
        ),
      ),
    );
  }
}
