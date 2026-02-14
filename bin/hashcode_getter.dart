// hashcode getter adalah representasi integer object kita, mirip toString yang merupakan representasi string, hashCode adalah representasi integer
// hashcode sangat bermanfaat untuk membuat struktur data unique seperti HashMap, HashSet, dll
// karena cukup menggunakan hashcode method untuk mendapatkan identitas unique object kita
// secara default hashcode akan mengembalikan nilai integer sesuai data di memory, namun kita bisa mengoverridenya jika ingin
// tidak mudah meng override method hashcode karena ada kontraknya
// sebanyak apapun hashcode dipanggil, untuk object yang sama, harus menghasilkan data integer yang sama 
// jika ada 2 object yang sama jika dibandingkan menggunakan method equals, maka nilai hashcode nya juga harus sama

import 'data/category.dart';

void main(){
  var category1 = Category("1", "laptop");
  var category2 = Category("1", "laptop");

  print(category1.hashCode);
  print(category2.hashCode);
}
