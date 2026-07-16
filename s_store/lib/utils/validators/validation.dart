

class TValidation {

  static String? validateEmptyText(String? fieldName,String? value){
    if(value==null||value.isEmpty){
      return '$fieldName is required';
    }
    return null;
  }

static String? validatEmail(String? value){
  if(value==null||value.isEmpty){
    return 'Email is required!';
  }

  final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  if(!emailRegExp.hasMatch(value)){
    return 'Invalid email address!';
  }else{
    return null ;
  }
}

static String? validatPassword(String? value){
 if(value==null||value.isEmpty){
  return 'Password is required!';
 }
 // check for minimum password lengeth 
 if(value.length<6){
  return 'password must be at least 6 characters long.!';
 }
 
  // check for upper case latter 
  if(!value.contains(RegExp(r'[A-Z]'))){
    return 'Password must be contain at least one upperCase letter.!';

  }

  // check for numbers 
  if(!value.contains(RegExp(r'[0-9]'))){
    return 'Password must contain at list one number.!';

  }

  // check for special characters
  if(!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))){
    return 'Password must contain at least one special character.!';
  }
   
   return null;
  
}

static String? validatePhoneNumber(String?value){
  if(value==null || value.isEmpty){
    return 'PhoneNumber is required!';
  }
  // retular experation for phoene number validation (assuming 10 digit us phone number formate )
  final phoneRegExp = RegExp(r'^\d{10}$');

  if(phoneRegExp.hasMatch(value)){
    return 'Invalid phone number format (10 digits required).!';
  }
  return null; 
}

}