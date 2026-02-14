// ini hanya contoh saja, tidak akan digunakan
// file ini akan digunakan untuk demonstrasi import

class Category {
  String id;
  String name;

  Category(this.id, this.name);     //constructor dari class Category

  bool operator ==(Object other){         //override operator ==
    if(other is Category){                //memeriksa apakah object lain adalah instance dari class Category
      if(id != other.id) return false;     //memeriksa apakah id sama
      if(name != other.name) return false;  //memeriksa apakah name sama
      return true;                        //jika keduanya sama, maka mengembalikan nilai true
    }else{
      return false;                       //jika bukan instance dari class Category, maka mengembalikan nilai false
    }
  }

  int get hashCode{                               //override hashCode getter
    var result = id.hashCode;                    //mengambil hashcode dari id
    result += name.hashCode;                     //mengambil hashcode dari name
    return result;                               //mengembalikan hashcode
  }
}