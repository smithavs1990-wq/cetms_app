mixin ValidateEmail{
  bool isValidEmail(String email){
    return RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
  }
}
mixin ValidatePhone{
  bool isValidPhoneNumber(String phone){
    return RegExp(r'^[0-9]{10}$').hasMatch(phone);
  }
}

class UserForm with ValidateEmail,ValidatePhone{
  String email='user@example.com';
  String phone='1234567890';

  void validateForm(){
    if(isValidEmail(email) && isValidPhoneNumber(phone)){
    }else{

    }
  }
}