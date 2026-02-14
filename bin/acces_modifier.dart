// secara default, saat kita membuat field atau method dalam sebuah class, maka semua field dan method tersebut bisa di akses oleh siapa saja
// kadang kadang kita ingin menyembunyikan field atau method tersebut dari akses luar, untuk itu kita bisa menggunakan acces modifier
// ada 2 jenis acces modifier, yaitu public dan private
// public adalah default, artinya field atau method bisa di akses oleh siapa saja
// private adalah kebalikan dari public, artinya field atau method hanya bisa di akses di dalam class itu sendiri
// untuk membuat field atau method menjadi private, kita bisa menambahkan underscore (_) di depan nama field atau method

class Product{                
  String? id;
  String? name;
  int? _quantity;        //private field, tidak bisa diakses diluar directory

  int? _getQuantity(){      //private method, tidak bisa diakses diluar directory
    return _quantity;
  }
}

// lanjutannya ada di file data/acces_modifier.dart


void main(){
  var product = Product();
  product.id = "1";
  product.name = "Product 1";
  product._quantity = 10;           //ini bisa karena masih dalam satu file
  print(product.id);
  print(product.name);
  print(product._getQuantity());
}