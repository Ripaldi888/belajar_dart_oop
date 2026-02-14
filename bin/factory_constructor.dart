// factory constructor adalah sebuah fitur dimana kita bisa membuat constructor untuk membuat object baru, namun logika cara 
// pembuatan object barunya bisa kita sesuaikan dengan yang kita inginkan
// misal kita ingin mengembalikan object yang sama berkali kali, kita bisa menggunakan factory constructor
// cara membuat factory constructor adalah dengan menambahkan kata kunci factory sebelum kata kunci constructor nya

class Database{                   //class
  Database(){                   //constructor
    print("database dibuat");     //akan dipanggil saat pertama kali object dibuat
  }

  static Database database = Database();      //membuat object database

  factory Database.getDatabase(){           //factory constructor
    return database;                        //mengembalikan object database 
  }
}

void main(){
  var database1 = Database.getDatabase();   //membuat object database 
  var database2 = Database.getDatabase();   //membuat object database

  print(database1 == database2);      //akan menghasilkan true karena object yang dikembalikan sama
}