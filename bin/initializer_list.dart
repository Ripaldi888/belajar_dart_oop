// saat kita membuat constructor atau named constructor, terdapat fitur yang bernama initializer list
// initializer list merupakan tempat kita bisa mengubah field pada object, sebelum block body constructor
// hal ini menjadi lebih mudah dibanding mengubah field didalam block body constructor
// cara membuat initializer list adalah dengan menambahkan titik dua (:) setelah parameter constructor, lalu diikuti dengan field yang ingin diubah
// contoh: constructor(parameter): field = parameter;



class Customer{
  String firstName = "";
  String lastName = "";
  String fullName = "";

  Customer(this.fullName)
    : firstName = fullName.split(" ")[0],        //mengambil index pertama dari string fullName
    lastName = fullName.split(" ")[1]{           //mengambil index kedua dari string fullName
      print('create new account');              //membuat block body constructor
    }

    
}

void main(){
  var customer = Customer("Muhamad Ripaldi");
  print(customer.fullName);
  print(customer.firstName);
  print(customer.lastName);
}