// kadang saat membuat constructor, biasanya kita membuat parameter yang hanya digunakan untuk mengubah nilai yang ada di field/property
// untuk kasus ini, kita bisa menggunakan formal parameter, dimana parameter kita bisa langsung mengubah sebutan field/property mana yang akan diubah
// formal parameter hanya bisa digunakan di constructor, tidak bisa digunakan di method
// caranya kita cukup ubah parameternya dengan menggunakan this,namaField nya, tanpa perlu menggunakan tipe data



class Person{
  String name = "guest";
  String? address;
  final String country = "Indonesia";

  Person(this.name, this.address);            //formal parameter
}

void sayHello(String name, String address, String country){
  print("hello $name, saya tinggal di $address di negara $country");
}

void main(){
  var person1 = Person("Ripaldi", "Jakarta");
  print(person1.name);
  print(person1.address);
  print(person1.country);
  sayHello(person1.name, person1.address!, person1.country);
}