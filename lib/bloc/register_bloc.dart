import 'dart:convert';
import 'package:responsi_2_mobile_paket1_h1d023013/helpers/api.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/helpers/api_url.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/model/register.dart';

class RegisterBloc {
  static Future<Register> register(
      {String? name, String? email, String? password}) async {
    String apiUrl = ApiUrl.register;
    var body = {
      "name": name,
      "email": email,
      "password": password,
      "password_confirmation": password
    };
    var response = await Api().post(apiUrl, body);
    var jsonObj = json.decode(response.body);
    return Register.fromJson(jsonObj);
  }
}