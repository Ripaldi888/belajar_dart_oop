// membuat exception sendiri
// selain menggunakan class exception yang sudah tersedia, kita juga bisa membuat class exception sendiri
// tidak ada komntrak dalam pembuatan class exception, kita bisa membuat class biasa
// namun sangat direkomendasikan jika membuat class exception baru, kita bisa melakukan implements ke class exception

class ValidationException implements Exception {
  String message;
  ValidationException(this.message);
}

class Validation {
  static void validate(String username, String password){
    if (username == ""){
      throw ValidationException("Username tidak boleh kosong");
    }else if(password == ""){
      throw ValidationException("Password tidak boleh kosong");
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
  try {                                                   //try digunakan untuk menangani exception
    Validation.validate("ripaldi", "");                        //memanggil method validate
  } on ValidationException catch (exception) {           //catch digunakan untuk menangani exception
  print("validation error ${exception.message}");         //mencetak exception jika ada exception
  } finally {
    print("selesai");                                     //finally akan selalu dieksekusi baik terjadi exception atau tidak
  }                                                      
}