import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../config/config.dart';

class UserService {
  Future<String> login(String username, String password) async {
    var url = Uri.https(Config().baseUrl, Config().login);
    var response = await http.post(
      url,
      body: {"username": username, "password": password},
    );
    if (response.statusCode == 201) {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      var data=jsonDecode(response.body);
      log("Token : ${data["token"]}");
      prefs.setString('token', data["token"]);
      return 'success';
    } else {
      return 'fail';
    }
  }
}
