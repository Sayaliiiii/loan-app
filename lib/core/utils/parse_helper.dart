String? parseString(dynamic baseString){
  if(baseString == null){
    return null;
  }
  if(baseString is String){
    return baseString;
  }
  return baseString.toString();
}

int? parseInt(dynamic baseInt){
  if(baseInt == null){
    return null;
  }
  if(baseInt is int){
    return baseInt;
  }
  if(baseInt is String){
    final int? value =int.tryParse(baseInt);
    if(value!=null){
      return value;
    }
  }
  if(baseInt is double){
    return baseInt.toInt();
  }

  return null;
}

double? parseDouble(dynamic baseDouble){
  if(baseDouble == null){
    return null;
  }
  if(baseDouble is double){
    return baseDouble;
  }
  if(baseDouble is int){
    return baseDouble.toDouble();
  }
  if(baseDouble is String){
    double? value =double.tryParse(baseDouble);
    if(value!=null){
      return value;
    }
  }

  return null;
}


bool? parseBool(dynamic baseBool){
  if(baseBool == null){
    return null;
  }
  if(baseBool is bool){
    return baseBool;
  }
  if(baseBool is String){
    if((baseBool.toLowerCase())=='true'){
      return true;
    }
    if((baseBool.toLowerCase())=='false'){
      return false;
    }
  }
  return false;
}