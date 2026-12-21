//implemente uma lista de produtos utilizando objetos da entidade Product.
//Implemente um método responsável por retornar todos os produtos cadastrados no repositório.

import 'dart:convert';

import 'package:aula01/features/chat/store/domain/entities/product.dart';
import 'package:http/http.dart' as http;

class ProductRepository {
  

  Future<List<Product>> getAllProducts() async {
    final Uri uri = Uri.parse('https://dummyjson.com/products');
    final http.Response response = await http.get(uri);
    //return _products;

    final List<Product> produtos = [];

    if (response.statusCode == 200) {
      final  productsAsMap = jsonDecode(response.body);

      // n for pego a chave do dicionario
      for (Map prd in productsAsMap['products']) {
        Product p = Product(
          id: prd['id'],
          nome: prd['title'],
          preco: prd['price'],
          categoria: prd['category'],
          avaliacao: prd['rating'],
          url: prd['thumbnail'],
        );
        produtos.add(p);
      }
    } else {
      throw Exception();
    }
    return produtos;
  }
}


Future<List<Product>> search ({required String text}) async {
  final Uri uri= Uri.parse('https://dummyjson.com/products/search?q=$text');
  final http.Response response = await http.get(uri);

  final List<Product> produtos = [];
  if (response.statusCode == 200) {
    final productsAsMap = jsonDecode(response.body);

    for(Map prd in productsAsMap ['products']) {
      Product p = Product (
        id: prd['id'],
        nome : prd['title'],
        preco: prd['price'],
        categoria: prd ['category'],
        avaliacao : prd['rating'],
        url: prd['thumbnail'],

      );
      produtos.add(p);

    }

    } else {
      throw Exception();

    }
    return produtos;
    
  }

