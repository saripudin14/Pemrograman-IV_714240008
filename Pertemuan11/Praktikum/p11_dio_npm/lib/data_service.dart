import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'user.dart';

class DataService {
  final String baseUrl = 'https://reqres.in/api';

  late final Dio dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'x-api-key': 'reqres_bbca121c38f748198e21e44314b34e2b',
      },
    ),
  );

  // ---------- D. GET (data mentah) ----------
  Future<dynamic> getUsers() async {
    try {
      final res = await dio.get('/users');

      debugPrint('STATUS: ${res.statusCode}');
      debugPrint('DATA  : ${res.data}');
      return res.data;
    } catch (e) {
      debugPrint('ERROR: $e');
      return null;
    }
  }

  // ---------- H. GET (model User) ----------
  Future<Iterable<User>?> getUserModel() async {
    try {
      final response = await dio.get('/users');

      if (response.statusCode == 200) {
        final users = (response.data['data'] as List)
            .map((user) => User.fromJson(user))
            .toList();

        return users;
      }

      return null;
    } on DioException catch (e) {
      debugPrint('DIO ERROR STATUS: ${e.response?.statusCode}');
      debugPrint('DIO ERROR DATA  : ${e.response?.data}');
      return null;
    } catch (e) {
      debugPrint('ERROR: $e');
      return null;
    }
  }

  // ---------- E + J. POST (model UserCreate) ----------
  Future<UserCreate?> postUser(UserCreate user) async {
    try {
      final response = await dio.post(
        '/users',
        data: user.toMap(),
      );

      debugPrint('STATUS: ${response.statusCode}');
      debugPrint('DATA  : ${response.data}');

      // ReqRes mengembalikan 201 (Created) untuk POST
      if (response.statusCode == 201) {
        return UserCreate.fromJson(response.data);
      }

      return null;
    } on DioException catch (e) {
      debugPrint('DIO ERROR STATUS: ${e.response?.statusCode}');
      debugPrint('DIO ERROR DATA  : ${e.response?.data}');
      return null;
    } catch (e) {
      debugPrint('ERROR: $e');
      return null;
    }
  }

  // ---------- F + CHALLENGE. PUT (model UserUpdate) ----------
  Future<UserUpdate?> putUser(String idUser, UserUpdate user) async {
    try {
      final response = await dio.put(
        '/users/$idUser',
        data: user.toMap(),
      );

      debugPrint('STATUS: ${response.statusCode}');
      debugPrint('DATA  : ${response.data}');

      // ReqRes mengembalikan 200 (OK) untuk PUT
      if (response.statusCode == 200) {
        return UserUpdate.fromJson(response.data);
      }

      return null;
    } on DioException catch (e) {
      debugPrint('DIO ERROR STATUS: ${e.response?.statusCode}');
      debugPrint('DIO ERROR DATA  : ${e.response?.data}');
      return null;
    } catch (e) {
      debugPrint('ERROR: $e');
      return null;
    }
  }

  // ---------- G. DELETE ----------
  Future<dynamic> deleteUser(String idUser) async {
    try {
      final response = await dio.delete('/users/$idUser');

      debugPrint('STATUS: ${response.statusCode}');
      debugPrint('DATA  : ${response.data}');

      // ReqRes mengembalikan 204 (No Content) untuk DELETE
      if (response.statusCode == 204) {
        return 'Delete user success';
      }

      return null;
    } on DioException catch (e) {
      debugPrint('DIO ERROR STATUS: ${e.response?.statusCode}');
      debugPrint('DIO ERROR DATA  : ${e.response?.data}');
      return null;
    } catch (e) {
      debugPrint('ERROR: $e');
      return null;
    }
  }
}