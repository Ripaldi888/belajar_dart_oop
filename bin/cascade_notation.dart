// cascade notation merupakan operator yang bisa kita gunakan untuk memberikan beberapa operasi pada object yang sama
// ada dua jenis cascade notation, yaitu ..(titik titik) dan ?..(tanda tanya titik titik)
// .. digunakan pada object yang tidak nullable, sedangkan ?.. digunakan pada object yang nullable


// kode tanpa cascade notation
class User{
  String? username;               //field
  String? name;                   //field
  String? email;                  //field

  void garis(){                   //method
    print("============");
  }
}

  User? createUser(){             //method  
    return null;
  }

void main(){
  var user = User();                                //membuat object user
  user.username = "ripadi";                         //mengubah field username
  user.name = "Muhamad Ripaldi";                    //mengubah field name
  user.email = "muhripaldi07@gmail.com";            //mengubah field email

  print(user.username);                             //mencetak field username
  print(user.name);                                 //mencetak field name
  print(user.email);                                //mencetak field email

  user.garis();                                     //memanggil method garis


  // kode dengan cascade notation
  var user2 = User();
  user2
    ..username = "abia"                         //mengubah field username menggunakan cascade notation
    ..name = "abia farrel"                      //mengubah field name menggunakan cascade notation
    ..email = "abia09@gmail.com";               //mengubah field email menggunakan cascade notation

  print(user2.username);                          //mencetak field username
  print(user2.name);                              //mencetak field name
  print(user2.email);                             //mencetak field email


  // kode nullable cascade notation
  User? user3 = createUser()
    ?..username = "abia"                         // ?.. digunakan pada object yang nullable
    ..name = "abia farrel"                      
    ..email = "abia09@gmail.com";               

  print(user3?.username);                          //mencetak field username
  print(user3?.name);                              //mencetak field name
  print(user3?.email);                             //mencetak field email





}