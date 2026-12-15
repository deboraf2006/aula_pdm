//implemente uma lista de produtos utilizando objetos da entidade Product.
//Implemente um método responsável por retornar todos os produtos cadastrados no repositório.

import 'dart:convert';

import 'package:aula01/features/chat/store/domain/entities/product.dart';
import 'package:http/http.dart' as http;

class ProductRepository {
  //Lista privada simulando o armazenamento de dados
  final List<Product> products = [
    //     Product(
    //       id: 1,
    //       nome: 'Creme corporal',
    //       categoria: 'Beleza & Cósmeticos',
    //       preco: 'R\$ 9,99',
    //       avaliacao: '4,9',
    //       url: 'https://www.drogaraia.com.br/_next/image?url=https%3A%2F%2Fproduct-data.raiadrogasil.io%2Fimages%2F9998069.webp&w=3840&q=40',
    //     ),

    //     Product(
    //       id: 2,
    //       nome: 'Vestido sem manga',
    //       categoria: 'Estilo',
    //       preco: 'R\$ 110,00',
    //       avaliacao: '4,6',
    //       url: 'https://encrypted-tbn3.gstatic.com/shopping?q=tbn:ANd9GcRuo_HS3l9y--Sn1ZKTya-IGAvbNlrDqS1szfA2LHa8q6bcFJXB84WqvWT_UHKJrkVfSbf4Xb49yhhOwdTb2Vsg2nlpaFigohNgq7jRSJkZ7XgFfk3kcY7Zuw&usqp=CAc',
    //     ),

    //     Product(
    //        id: 4,
    //        nome: 'Creme Salon line',
    //        categoria: 'Cósmetico',
    //        preco: 'R\$ 40,00',
    //        avaliacao: '4,5',
    //        url: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4uEYx0sX5yhzj-k8rbolERYiO_Hcza-JdirH0VwEKdQ&s=10',
    //     ),
  ];

  Future<List<Product>> getAllProducts() async {
    final Uri uri = Uri.parse('https://dummyjson.com/products');
    final http.Response response = await http.get(uri);
    //return _products;

    final List<Product> produtos = [];

    if (response.statusCode == 200) {
      final Map productsAsMap = jsonDecode(response.body);
      // nfor pego a chave do dicionario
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
