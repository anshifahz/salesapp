import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String loginUrl = 'https://api.accounts.vikncodes.com/api/v1/users/login';
  static const String saleListUrl = 'https://www.api.viknbooks.com/api/v10/sales/sale-list-page/';
  static const String userProfileBaseUrl = 'https://www.api.viknbooks.com/api/v10/users/user-view';


  static Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse(loginUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({"username": username,"password": password,"is_mobile": true
        }),
      );if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        String? token;
        int? userId;

        if (data['data'] != null) {
          token = data['data']['access'] ?? data['data']['token'];
          userId = data['data']['user_id'];
        } else {
          token = data['access'] ?? data['token'];
          userId = data['user_id']; }

        if (token != null && userId != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('token', token);
          await prefs.setInt('user_id', userId);
          return {'success': true, 'message': 'Login successful'};} else {
           return {'success': false, 'message': 'Invalid response format: Missing token or user ID.'};
        }
      } else {
        final errorData = jsonDecode(response.body);
        return {'success': false, 'message': errorData['error'] ?? 'Login failed. Please check credentials.'};}
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }}
static Future<List<dynamic>> getSalesList(int pageNumber, {String searchQuery = ""}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      final userId = prefs.getInt('user_id');
if (token == null || userId == null) return [];

      final payload = {
        "BranchID": 1,
        "CompanyID": "1901b825-fe6f-418d-b5f0-7223d0040d08",
        "CreatedUserID": userId,
        "PriceRounding": 2,
        "page_no": pageNumber,
        "items_per_page": 10,
        "type": "Sales",
        "WarehouseID": 1,
        "search": searchQuery};

      final response = await http.post(
        Uri.parse(saleListUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(payload),);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['data'] ?? []; }
      return [];
    } catch (e) {
      print('Error fetching sales list: $e');
      return []; }
  }

  static Future<Map<String, dynamic>?> getUserProfile() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      final userId = prefs.getInt('user_id');

      if (token == null || userId == null) return null;

      final response = await http.get(
        Uri.parse('$userProfileBaseUrl/$userId/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['data']; }
      return null;
    } catch (e) {
      print('Error fetching user profile: $e');
      return null;
    }}
static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('user_id');}}
