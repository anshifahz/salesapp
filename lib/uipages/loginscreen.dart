import 'package:flutter/material.dart';
import 'package:saleapp/api_service.dart';
import 'package:saleapp/uipages/home.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController(text: "Rabeeh@vk");
  final TextEditingController _passwordController = TextEditingController(text: "Rabeeh@000");
  bool _isPasswordVisible = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;}

    setState(() {
      _isLoading = true; });

    final result = await ApiService.login(username, password);

    setState(() {
      _isLoading = false;});

    if (result['success']) {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),);
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message'].toString())),
      ); }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1014), 
      body: Container(
       
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1F221A), 
              Color(0xFF0D1424), 
              Color(0xFF181024), ],
            stops: [0.0, 0.5, 1.0],
          ),),
        child: SafeArea(
          child: Column(
            children: [
            
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0, right: 16.0),
                  child: TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.g_translate_rounded, 
                      color: Color(0xFF00A3FF), 
                      size: 20),
                    label: const Text(
                      'English',
                      style: TextStyle(
                        color: Colors.white, 
                        fontSize: 14
                      ),
                    ),),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 60),
                      
                      const Text(
                        'Login',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),),
                      const SizedBox(height: 8),
                     
                      const Text(
                        'Login to your vikn account',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white54,
                        ),
                      ),
                      const SizedBox(height: 40),
                      
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A1016), 
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFF1C273D), 
                            width: 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            _buildTextField(
                              icon: Icons.person_outline,
                              label: 'Username',
                              controller: _usernameController,
                            ),
                            const Divider(
                              height: 1,
                              thickness: 1,
                              color: Color(0xFF1C273D),
                            ),
                            _buildTextField(
                              icon: Icons.vpn_key_outlined,
                              label: 'Password',
                              controller: _passwordController,
                              isPassword: true,
                            ),
                          ], ),
                      ),
                      const SizedBox(height: 24),
                     
                      TextButton(
                        onPressed: () {
                   },
                        child: const Text(
                          'Forgotten Password?',
                          style: TextStyle(
                            color: Color(0xFF00A3FF), 
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),),),
                      const SizedBox(height: 24),
                      
                      ElevatedButton(
                        onPressed: _isLoading ? null : _handleLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A6DF5), 
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                          elevation: 0, ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (_isLoading)
                              const SizedBox(
                                width: 20, 
                                height: 20, 
                                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                            else
                              const Text(
                                'Sign in',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            if (!_isLoading) const SizedBox(width: 8),
                            if (!_isLoading) const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                          ],
                        ),
                      ), ],),),
              ),
           
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an Account?",
                      style: TextStyle(
                        color: Colors.white54, 
                        fontSize: 14,
                      ),),
                    TextButton(
                      onPressed: () {
                   },
                      child: const Text(
                        'Sign up now!',
                        style: TextStyle(
                          color: Color(0xFF00A3FF),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),),
                  ],
                ),
              ), ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required IconData icon,
    required String label,
    required TextEditingController controller,
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF00A3FF), size: 22),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white54, 
                    fontSize: 11,
                  ),
                ),
                TextField(
                  controller: controller,
                  obscureText: isPassword && !_isPasswordVisible,
                  style: const TextStyle(
                    color: Colors.white, 
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: const InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 4),
                    border: InputBorder.none,
                  ),
                ),
              ],
            ),
          ),
          if (isPassword)
            IconButton(
              icon: Icon(
                _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                color: const Color(0xFF00A3FF),
                size: 20,
              ),
              onPressed: () {
                setState(() {
                  _isPasswordVisible = !_isPasswordVisible;
                });
              },
            ),
        ],
      ),
    );
  }
}
