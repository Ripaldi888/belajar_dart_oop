// sebelumnya kita sudah bahas bahwa parent class untuk semua class kecuali null adalah object 
// di dalam object, terdapat method toString(), method ini merupakan method untuk representasi string dari object
// contohnya saat kita menggunakan function print(object), sebenernya yang dipanggil adalah print(object.toString())
// kita bisa mengoverride method toString() jika ingin mengimplementasikan representasi data string dari class yang kita buat

class Product{
  String? id;
  String? name;
  int? _quantity;

  int? getQuantity(){                             //method untuk mengambil nilai _quantity
    return _quantity;
  }

  String toString(){                            //method untuk representasi string dari object
    return "Product(id: $id, name: $name, quantity: $_quantity)";
  }
}

void main(){
  var product = Product();
  product.id = "1";
  product.name = "laptop";
  product._quantity = 10;

  var product2 = Product();
  product2.id = "2";
  product2.name = "mouse";
  product2._quantity = 20;

  print(product);
  print(product.toString());
  print(product2);
}