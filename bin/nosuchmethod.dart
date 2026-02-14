// noSuchMethod merupakan sebuah method yang terdapat di class object yang kita bisa override untuk mendeteksi atau bereaksi
// ketika sebuah method yang tidak ada dipanggil
// noSuchMethod hanya bisa digunakan ketika tipe objectnya adalah dynamic atau sebuah abstract class

import 'dart:mirrors';

class Repository{
  final String _name;
  Repository(this._name);

  noSuchMethod(Invocation invocation){                          //method ini akan dipanggil ketika method yang tidak ada dipanggil
    var column = MirrorSystem.getName(invocation.memberName);   //mengambil nama method yang dipanggil
    var value = invocation.positionalArguments.first;           //mengambil argumen pertama dari method yang dipanggil
    var sql = "select * from $_name where $column = $value";    //membuat query sql
    print(sql);                                                 //mencetak query sql
  }
}

void main(){
  dynamic repository = Repository("products");      //menggunakan dynamic agar bisa memanggil method yang tidak ada
  repository.id("1");                             //memanggil method yang tidak ada
  repository.name("laptop");                      //memanggil method yang tidak ada
  repository.price("1000");                       //memanggil method yang tidak ada
}

