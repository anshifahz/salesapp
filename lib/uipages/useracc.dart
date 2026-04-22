import 'package:flutter/material.dart';
import 'package:saleapp/api_service.dart';
import 'package:saleapp/uipages/home.dart';
import 'package:saleapp/uipages/loginscreen.dart';

class uacc extends StatefulWidget {
  const uacc({Key? key}) : super(key: key);

  @override
  State<uacc> createState() => _uaccState();
}

class _uaccState extends State<uacc> {
  Map<String, dynamic>? userProfile;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final profile = await ApiService.getUserProfile();
    setState(() {
      userProfile = profile;
      isLoading = false;
    });
  }

  Future<void> _handleLogout() async {
    await ApiService.logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              
              Container(
                margin: const EdgeInsets.only(
                  left: 16.0,
                  right: 16.0,
                  top: 16.0,
                  bottom: 24.0,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 24.0,
                ),
                decoration: BoxDecoration(
                  color: const Color(
                    0xFF131313,
                  ), 
                  borderRadius: BorderRadius.circular(36),
                ),
                child: Column(
                  children: [
                   
                    Row(
                      children: [
                        
                        Container(
                          width: 68,
                          height: 68,
                          decoration: BoxDecoration(
                            color: Colors
                                .black, 
                            borderRadius: BorderRadius.circular(22),
                          ),

                          child: const Icon(
                            Icons.person,
                            color: Colors.white24,
                            size: 40,
                          ),
                        ),
                        const SizedBox(width: 16),

                        Expanded(
                          child: isLoading 
                            ? const Center(child: CircularProgressIndicator(color: Colors.white24))
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    userProfile != null ? '${userProfile?['first_name'] ?? ''} ${userProfile?['last_name'] ?? ''}'.trim() : 'David Arnold',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    userProfile != null ? (userProfile?['email'] ?? 'no-email@cabzing') : 'david12@cabzing',
                                    style: const TextStyle(
                                      color: Color(0xFF8CA5CD), 
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                        ),

                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.edit_outlined,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),

                    
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            pillColor: const Color(
                              0xFFAECFFF,
                            ), 
                            iconColor: const Color(
                              0xFF2B5B84,
                            ),
                            icon: Icons.stars_outlined,
                            title: '4.3',
                            titleWidget: const Icon(
                              Icons.star,
                              color: Colors.white,
                              size: 14,
                            ),
                            subtitle1: '2,211',
                            subtitle2: 'rides',
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildStatCard(
                            pillColor: const Color(
                              0xFFC7E5DC,
                            ), 
                            iconColor: const Color(
                              0xFF2E636A,
                            ), 
                            icon: Icons.verified_user_outlined,
                            title: 'KYC',
                            titleWidget: const Padding(
                              padding: EdgeInsets.only(left: 2.0),
                              child: Icon(
                                Icons.check_circle_outline,
                                color: Colors.white70,
                                size: 14,
                              ),
                            ),
                            subtitle1: 'Verified',
                            subtitle2: '',
                          ),
                        ),],
                    ),
                    const SizedBox(height: 28),
InkWell(
                      onTap: _handleLogout,
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        decoration: BoxDecoration(
                          color: const Color(0xFF090909), 
                          borderRadius: BorderRadius.circular(24),),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(
                              Icons.logout,
                              color: Color(0xFFE53935),
                              size: 20,),
                            SizedBox(width: 8),
                            Text(
                              'Logout',
                              style: TextStyle(
                                color: Color(0xFFE53935), 
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),],
                        ),
                      ),
                    ),
                  ],),),

              
              const SizedBox(height: 8),

              _buildMenuItem(Icons.contact_support_outlined, 'Help'),
              _buildMenuItem(
                Icons.help_outline_rounded,
                'FAQ',), 
              _buildMenuItem(Icons.person_add_outlined, 'Invite Friends'),
              _buildMenuItem(Icons.policy_outlined, 'Terms of service'),
              _buildMenuItem(Icons.privacy_tip_outlined, 'Privacy Policy'),

              const SizedBox(height: 32),
            ], ),
        ),),

   
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        color: Colors.black,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            GestureDetector(
              onTap: () {
                 Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
              },
              child: _buildBottomNavItem(Icons.home_outlined, false),
            ),
            _buildBottomNavItem(Icons.send_outlined, false),
            _buildBottomNavItem(Icons.notifications_none, false),
        
            _buildBottomNavItem(Icons.person_outline, true),],
        ),
      ),);}
 Widget _buildStatCard({
    required Color pillColor,
    required Color iconColor,
    required IconData icon,
    required String title,
    required Widget titleWidget,
    required String subtitle1,
    required String subtitle2,}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF080808),
        borderRadius: BorderRadius.circular(24), ),
      child: Row(
        children: [

          Container(
            width: 36,
            height: 72,
            decoration: BoxDecoration(
              color: pillColor,
              borderRadius: BorderRadius.circular(20),),
            child: Icon(icon, color: iconColor, size: 20),),
          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 4),
                    titleWidget,
                  ],
                ),
                const SizedBox(height: 6),
                if (subtitle2.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        subtitle1,
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        subtitle2,
                        style: const TextStyle(
                          color: Color(0xFF8CA5CD),
                          fontSize: 13,
                        ),
                      ),],
                  )
                else
                  Text(
                    subtitle1,
                    style: const TextStyle(color: Colors.white60, fontSize: 13),
                  ),
              ],
            ),),
        ],
      ),);
  }

 
  Widget _buildMenuItem(IconData icon, String title) {
    return InkWell(
      onTap: () {
},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFFB0B0B0), size: 24),
            const SizedBox(width: 20),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            const Icon(Icons.chevron_right, color: Colors.white38, size: 22),
          ],
        ),
      ),);}


  Widget _buildBottomNavItem(IconData icon, bool isSelected) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isSelected ? Colors.white : const Color(0xFF555555),
          size: 28,),
        if (isSelected)
          Container(
            margin: const EdgeInsets.only(top: 6),
            width: 4,
            height: 4,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),)
        else
          const SizedBox(height: 10), 
      ],
    );
  }
}
