import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

void main() async {
  final loginUrl = 'https://api.accounts.vikncodes.com/api/v1/users/login';
  
  try {
    final loginResponse = await http.post(
      Uri.parse(loginUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "username": "Rabeeh@vk",
        "password": "Rabeeh@000",
        "is_mobile": true
      }),
    );
    
    final data = jsonDecode(loginResponse.body);
    final token = data['data']['access'];
    final userId = data['user_id'];
    
    final userResponse2 = await http.get(
      Uri.parse('https://www.api.viknbooks.com/api/v10/users/user-view/' + userId.toString() + '/'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ' + token.toString()
      }
    );
    File('user.json').writeAsStringSync(userResponse2.body);
    
  } catch (e) {
    print('Error: ' + e.toString());
  }
}
