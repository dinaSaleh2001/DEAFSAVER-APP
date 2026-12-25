import 'dart:convert';

extension ObjectToJson on Object {
  Map<String, dynamic> get toMapJson {
    var body = jsonEncode(this);
    var json = jsonDecode(body) as Map<String,dynamic>;

    return json;
  }
}



extension StringToJson on String {
  Map<String, dynamic> get toMap {

    Map<String, dynamic> json = jsonDecode(this);
    return json;
  }
}