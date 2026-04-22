import 'package:flutter/material.dart';
import 'package:saleapp/uipages/invoicescn.dart';
import 'package:saleapp/uipages/useracc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 10),Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,children: [
                   
                      SizedBox(
                        width: 28,
                        height: 28,
                        child: Stack(
                          children: [
                            Positioned(
                              left: 0,
                              top: 6,
                              child: Container(
                                width: 16,
                                height: 12,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF4285F4),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(4),
                                    bottomLeft: Radius.circular(4),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 6,
                              top: 0,
                              child: Container(
                                width: 12,
                                height: 26,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E65FF),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'CabZing',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                            TextSpan(
                              text: '°',
                              style: TextStyle(
                                color: Color(0xFF1E65FF),
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  Stack(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xFF1A1A1A),
                        child: Icon(Icons.person, color: Colors.grey),
                      ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF5252),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black, width: 2),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),

           
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF121212),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: const TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'SAR ', 
                                    style: TextStyle(color: Colors.white54, fontSize: 13, fontWeight: FontWeight.w500)
                                  ),
                                  TextSpan(
                                    text: '2,78,000.00', 
                                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)
                                  ),
                                ]
                              ),
                            ),
                            const SizedBox(height: 4),
                            RichText(
                              text: const TextSpan(
                                children: [
                                  TextSpan(
                                    text: '+21% ', 
                                    style: TextStyle(color: Color(0xFF00FF87), fontSize: 12, fontWeight: FontWeight.w500)
                                  ),
                                  TextSpan(
                                    text: 'than last month.', 
                                    style: TextStyle(color: Colors.white54, fontSize: 12)
                                  ),
                                ]
                              ),
                            ),
                          ],
                        ),
                        const Text('Revenue', style: TextStyle(color: Colors.white70, fontSize: 14)),
                      ],
                    ),
                    const SizedBox(height: 40), 
                    
                   
                    SizedBox(
                      height: 140, 
                      width: double.infinity,
                      child: CustomPaint(
                        painter: _ChartPainter(),
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    const Center(
                      child: Text('September 2023', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    ),
                    const SizedBox(height: 16),
                    
                    
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildDateItem('01', false),
                          _buildDateItem('02', true), 
                          _buildDateItem('03', false),
                          _buildDateItem('04', false),
                          _buildDateItem('05', false),
                          _buildDateItem('06', false),
                          _buildDateItem('07', false),
                          _buildDateItem('08', false),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),


              _buildListItem(
                icon: Icons.timer_outlined,
                iconBgColor: const Color(0xFFF6F0EC), 
                iconColor: const Color(0xFF2E636A),   
                title: 'Bookings',
                count: '123',
                subtitle: 'Reserved',
                onTap: () {},
              ),
  
              _buildListItem(
                icon: Icons.assignment_outlined,
                iconBgColor: const Color(0xFFC7E5DC), 
                iconColor: const Color(0xFF2E636A),  
                title: 'Invoices',
                count: '10,232.00',
                subtitle: 'Rupees',
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const InvoiceScreen()));
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
  
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(top: 12, bottom: 24),
        color: Colors.black,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildBottomNav(Icons.home_outlined, true, () {}),
            _buildBottomNav(Icons.send_outlined, false, () {}),
            _buildBottomNav(Icons.notifications_none, false, () {}),
            _buildBottomNav(Icons.person_outline, false, () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const uacc()));
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildDateItem(String day, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF1E65FF) : const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        day,
        style: const TextStyle(
          color: Colors.white, 
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildListItem({
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required String title,
    required String count,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF151515), 
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 85,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(icon, color: iconColor, size: 26),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 6),
                  Text(count, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(subtitle, style: const TextStyle(color: Color(0xFF666666), fontSize: 13)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav(IconData icon, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon, 
            color: isSelected ? Colors.white : const Color(0xFF555555), 
            size: 28
          ),
          if (isSelected)
            Container(
              margin: const EdgeInsets.only(top: 6),
              width: 4,
              height: 4,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            )
          else
            const SizedBox(height: 10), 
        ],
      ),
    );
  }
}


class _ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    
    final paintLine = Paint()..color = const Color(0xFF222222)..strokeWidth = 1;
    final textStyle = const TextStyle(color: Color(0xFF555555), fontSize: 10);

    for (int i = 0; i <= 4; i++) {
      double y = size.height - (i * size.height / 4);
      
      canvas.drawLine(Offset(25, y), Offset(size.width, y), paintLine);
      
     
      String label = i == 0 ? '0' : '${i}k';
      TextPainter tp = TextPainter(
        text: TextSpan(text: label, style: textStyle),
        textDirection: TextDirection.ltr,
      );
      tp.layout();
      tp.paint(canvas, Offset(0, y - tp.height / 2));
    }

 
    final points = [
      Offset(25, size.height), 
      Offset(size.width * 0.15, size.height * 0.45),
      Offset(size.width * 0.25, size.height * 0.55),
      Offset(size.width * 0.35, size.height * 0.05), 
      Offset(size.width * 0.45, size.height * 0.4),
      Offset(size.width * 0.55, size.height * 0.25),
      Offset(size.width * 0.65, size.height * 0.5),
      Offset(size.width * 0.75, size.height * 0.45),
      Offset(size.width * 0.85, size.height * 0.65),
      Offset(size.width * 0.95, size.height * 0.3),
      Offset(size.width, size.height * 0.35),
    ];

    Path graphPath = Path();
    graphPath.moveTo(points.first.dx, points.first.dy);

   
    for (int i = 0; i < points.length - 1; i++) {
      final p0 = points[i];
      final p1 = points[i + 1];
      graphPath.cubicTo(
        (p0.dx + p1.dx) / 2, p0.dy,
        (p0.dx + p1.dx) / 2, p1.dy,
        p1.dx, p1.dy,
      );
    }

    Path fillPath = Path.from(graphPath);
    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(25, size.height);
    fillPath.close();

    Paint fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFF00A3FF).withOpacity(0.35),
          const Color(0xFF00A3FF).withOpacity(0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawPath(fillPath, fillPaint);

    Paint strokePaint = Paint()
      ..color = const Color(0xFF00A3FF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;

    canvas.drawPath(graphPath, strokePaint);


    double peakX = size.width * 0.35;
    double peakY = size.height * 0.05;
    
    Paint verticalLinePaint = Paint()
      ..color = const Color(0xFF444444)
      ..strokeWidth = 1.5;
   
    canvas.drawLine(Offset(peakX, 0), Offset(peakX, size.height), verticalLinePaint);


    TextPainter tpVal = TextPainter(
      text: const TextSpan(
        text: 'SAR 3945.00', 
        style: TextStyle(
          color: Colors.white, 
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ) ),
      textDirection: TextDirection.ltr,);
    tpVal.layout();
    tpVal.paint(canvas, Offset(peakX - tpVal.width / 2, -20));}

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;}
}
