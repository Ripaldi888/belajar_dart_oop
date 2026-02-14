// static merupakan sebuah kata kunci yang digunakan untuk membuat field dan method yang bisa diakses tanpa harus membuat objectnya
// saat kita membuat field atau method yang static, artinya dia secara otomatis bisa diakses oleh object manapun, oleh karena itu
// perlu hati hati ketika membuat field atau method status
// field atau method static bisa diakes oleh method yang tidak static
// namun field atau method static tidak bisa mengakses field atau method yang tidak static
// biasanya static digunakan untuk membuat utility
// untuk mengakses static field atau method, kita bisa langsung menggunakan nama class diikuti dengan titik dan static field atau methodnya


class Math{
  var name = "";
  var author = "";

  static int sum(int first, int second){                  //static method bisa diakses tanpa membuat object
    return first + second;
  }

}


class Application{
  static final String name = "Belajar dart OOP";         //static field bisa diakses tanpa membuat object, biasanya di set final agar tidak bisa diubah
  static final String author = "Ripaldi";                 //static field bisa diakses tanpa membuat object


}

void main(){

  var math = Math();                            // biasanya tanpa static perlu membuat object seperti ini
  math.name = "Math";
  math.author = "Ripaldi";
  print(math.name);
  print(math.author);

  print(Application.name);                 //mengakses static field tanpa perlu membuat object sepeti diatas
  print(Application.author);                 //mengakses static field
  print(Math.sum(1,2));                    //mengakses static method
}
