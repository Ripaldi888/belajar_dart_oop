// Typedef merupakan fitur dimana kita bisa membuat alias untuk tipe data lainnya
// ini cocok ketika misal terdapat class dengan nama yang sama, sehingga kita bisa menggunakan alias untuk nama lain
// atau kita bisa mempersingkat nama class yang panjang dengan alias


class Sum{
  int first;                        //field pertama
  int second;                       //field kedua

  Sum(this.first, this.second);     //constructor

  int call(){                       //method call()
    return first + second;
  }
}

typedef Total = Sum;          //membuat alias untuk class Sum
typedef Jumlah = Sum;         //membuat alias untuk class Sum

void main(){
  var sum = Sum(10, 1);        //membuat object dari class Sum
  var total = Total(10, 2);  //membuat object dari class Sum menggunakan alias Total
  var jumlah = Jumlah(10, 3); //membuat object dari class Sum menggunakan alias Jumlah

  print(sum());                 //memanggil method call() dari object sum
  print(total());               //memanggil method call() dari object total
  print(jumlah());              //memanggil method call() dari object jumlah
}