// variable shadowing adalah kejadian ketika kita membuat variable dengan nama yang sama di scope yang menutupi variable dengan nama
// yang sama di scope atasnya
// ini biasa terjadi ketika membuat nama parameter di method sama dengan nama property di class
// saat terjadi variable shadowing, maka secara otomatis variable di scope diatasnya tidak akan bisa diakses


class PersonShadowing{

  String name = "guest";
  String? address;
  final String country = "Indonesia";

  PersonShadowing(String name, String address){
    name = name;            //variable shadowing, name tidak berubah
    address = address;        //variable shadowing, address tidak berubah
  }
}


void main(){
  var person2 = PersonShadowing("Ripaldi", "Jakarta");        //object person2 tidak berubah
  print(person2.name);
  print(person2.address);
  print(person2.country);
}
