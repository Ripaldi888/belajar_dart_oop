// callable class merupakan class yang bisa dipanggil seperti function
// untuk membuat callable class, kita perlu menambahkan sebuah method bernama call() di class tersebut
// parameter dan return value dari method bisa disesuaikan sesuai keinginan kita
// setelah membuat objectnya, kita bisa langsung memanggil method call() tersebut menggunakan nama objectnya saja

class Sum{
  int first;                            //field pertama
  int second;                           //field kedua

  Sum(this.first, this.second);         //constructor

  int call(){
    return first + second;              //method call()
  }

}

void main(){

  var sum1 = Sum(10,20);              // tanpa call
  print(sum1.first);                    //mencetak field first dari object sum1
  print(sum1.second);                   //mencetak field second dari object sum1
  print(sum1());                        //mencetak dari object sum1 bukan dari method call()


  var sum = Sum(10,10);                //membuat object dari class Sum
  print(sum());                         //memanggil method call() dari object sum
}