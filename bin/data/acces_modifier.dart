import '../acces_modifier.dart';

void main(){
  var product = Product();
  product.id = "1";
  product.name = "laptop";
  // product._quantity = 10;       //error, karena private field tidak bisa diakses diluar directory
  // product._getQuantity();        //error, karena private method tidak bisa diakses diluar directory
  print(product.id);
  print(product.name);
  // print(product._getQuantity());
}