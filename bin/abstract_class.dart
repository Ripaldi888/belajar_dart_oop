// saat kita membuat class, kita bisa menjadikan sebuah class sebagai abstract class.
// abstract class artinya, class tersebut tidak bisa dibuat sebagai object secara langsung, hanya bisa diturunkan saja
// untuk membuah sebuah abstract class, kita bisa menggunakan kata kunci abstract sebelum kata kunci class
// dengan demikian abstract class bisa digunakan sebagai kontrak untuk class child


abstract class Location{      //abstract class
  String? name;
}

class City extends Location{   //class child
  City(String name){            //constructor dari class child
    this.name = name;
  }
}

void main(){
  // var location = Location();   //error, karena abstract class tidak bisa dibuat sebagai object secara langsung
  // print(location.name);   //output: null

  var city = City("Jakarta");        //membuat object city dari class City
  print(city.name);         //output: Jakarta
}