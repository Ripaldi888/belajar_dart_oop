// saat kita membuat block kode di dalam block contructor atau method dalam class, kita bisa menggunakan kata kunci this untuk mengakses object saat ini
// misal kadang kita butuh mengakses sebuah field yang namanya sama dengan parameter method, hal ini tidak bisa dilakukan jika langsung
// menyebut field, kita bisa mengakses nama field tersebut dengann kata kunci this
// this juga bisa digunakan untuk mengakses method
// this juga bisa digunakan untuk menngatasi masalah variable shadowing

// sebelumnya tidak bisa karena masalah variable shadowing
// class PersonShadowing{

//   String name = "guest";
//   String? address;
//   final String country = "Indonesia";

//   PersonShadowing(String name, String address){
//     name = name;            //variable shadowing, name tidak berubah
//     address = address;        //variable shadowing, address tidak berubah
//   }
// }


// void main(){
//   var person2 = PersonShadowing("Ripaldi", "Jakarta");        //object person2 tidak berubah
//   print(person2.name);
//   print(person2.address);
//   print(person2.country);
// }


class PersonShadowing{

  String name = "guest";
  String? address;
  final String country = "Indonesia";

  PersonShadowing(String name, String address){
    this.name = name;            //variable shadowing tadi diatasi dengan this
    this.address = address;        //variable shadowing tadi diatasi dengan this
  }
}


void main(){
  var person2 = PersonShadowing("Ripaldi", "Jakarta");        //object person2 tidak berubah
  print(person2.name);
  print(person2.address);
  print(person2.country);
}
