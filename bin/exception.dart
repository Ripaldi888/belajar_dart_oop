// saat kita membuat aplikasi, kita tidak akann terhindar dengan yang namanya error
// error direpresentasikan dengan istilah exception, dan semua direpresentasikan dalam bentuk kelas exception
// kita bisa menggunakan class exception sendiri, atau menggunakan yang sudah disediakan 
// untuk membuat sebuah exception, kita bisa menggunakan kata kunci throw, diikuti dengan object exceptionnya


// membuat exception
class Validation{                                               //membuat class Validation
  static void validate(String username, String passoword){     //membuat method validate
    if (username == ""){
      throw Exception("Username tidak boleh kosong");         //membuat exception
    }else if(passoword == ""){
      throw Exception("Password tidak boleh kosong");         //membuat exception
    }else{
      print("Login berhasil");
    }
  }
}


// try catch
// saat kita memanggil sebuah method yang bisa menyebabkan exception, maka secara otomatis program akan berhenti
// jika tidak ingin program berhenti, kita perlu menagkap exception tersebut, dan melakukan sesuatu ketika terjadi exception
// untuk menagkap exception, kita bisa menggunakan try catch
// cara menggunakannya sangat mudah, di block try, kita panggil method yang bisa menyebabkan exception, dan di blok catch, kita
// bisa melakukan sesuatu ketika terjadi exception
void main(){
  try {                                                     //try digunakan untuk menangani exception
    Validation.validate("Ripaldi", "");                        //memanggil method validate
  } catch (e) {                                             //catch digunakan untuk menangani exception
    print(e);                                               //mencetak exception jika ada exception
  }
}




