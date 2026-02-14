// untuk membandingkan dua buah object apakah sama atau tidak, biasana kita menggunakan operator ==
// secara default operator == adalah milik class object, implementasinya jika kita menggunakan operator == milik class object
// adalah akan melakukan pengecekan kesamaan object dari lokasi memory
// kadang kadang kita ingin mengimplementasikan logika untuk membandingkan object 
// untuk hal ini, kita bisa melakukan override operator == yang ada di class object

import 'data/category.dart';

void main(){
  var category1 = Category("1", "laptop");
  var category2 = Category("1", "laptop");

  print(category1 == category2);        //hasilnya true karena operator == sudah di override
}
