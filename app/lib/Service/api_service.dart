import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:hashnex/Model/login_model.dart';
import 'package:hashnex/Model/register_model.dart';
import 'package:hashnex/Service/url_constant.dart';

import '../Model/deal_model.dart';
import '../Model/success_model.dart';

class ApiService {

  Future<Login?> login(String email, String password) async {
    final url = Uri.parse(LOGIN);
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'email': email,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final loginResponse = Login.fromJson(data);
        return loginResponse;
      } else {
        print('Login failed: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }

  Future<Register?> register(String name, String email, String password) async {
    final url = Uri.parse(REGISTER);
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'name':name,
          'email': email,
          'password': password
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final RegisterResponse = Register.fromJson(data);
        return RegisterResponse;
      } else {
        print('Registration failed: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }


  Future<List<Deal>> fetchDeals() async {
    final response = await http.post(Uri.parse(DEAl));
    print("API Status: ${response.statusCode}");
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List deals = data['data'];
      return deals.map((e) => Deal.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load deals");
    }
  }

  Future<Success?> deal_take(int user_id, int deal_id) async {
    final url = Uri.parse(DEAl_TAKE);
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'user_id': user_id,
          'deal_id': deal_id,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final successResponse = Success.fromJson(data);
        return successResponse;
      } else {
        print('Deal failed: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }

  Future<Success?> deal_leave(int user_id, int deal_id) async {
    final url = Uri.parse(DEAl_LEAVE);
    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'user_id': user_id,
          'deal_id': deal_id,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final successResponse = Success.fromJson(data);
        return successResponse;
      } else {
        print('Deal failed: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }
}

