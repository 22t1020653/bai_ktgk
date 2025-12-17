import 'package:bai_ktgk/bai7/product.dart';
import 'package:dio/dio.dart';
class Api {
  Future<List<Product>> getAllProduct() async {
    var dio = Dio();
    var url = "https://fakestoreapi.com/products";
    var respone = await dio.request(url);
    List<Product> ls = [];
    if (respone.statusCode == 200) {
      List data = respone.data;
      ls = data.map((json) => Product.fromJson(json)).toList();
    } else {
      print('Loi');
    }
    return ls;
  }
}

var testApi = Api();