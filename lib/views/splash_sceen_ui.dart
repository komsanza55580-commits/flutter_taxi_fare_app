import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'taxi_fare_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // แสดง Splash 3 วินาที แล้วไปหน้าคำนวณค่าโดยสาร
    _timer = Timer(const Duration(seconds: 30), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const TaxiFareUi()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    const Color lightBlue = Color(0xFF64B5F6);

    return Scaffold(
      backgroundColor: const Color(0xFFFEF7FF),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/profile.png',
                      width: width * 0.45,
                      errorBuilder: (context, error, stackTrace) => Icon(
                        Icons.local_taxi,
                        size: width * 0.3,
                        color: Colors.amber,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Taxi Fare Calculator',
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.bold,
                        color: lightBlue,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'คำนวณค่าโดยสารแท็กซี่',
                      style: TextStyle(
                        fontSize: width * 0.03,
                        color: lightBlue,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.amber,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // ส่วนท้าย: รูปผู้จัดทำ + ชื่อ + รหัสนักศึกษา
            Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipOval(
                    child: Image.asset(
                      'assets/images/chanintorn.png', // TODO: ใส่รูปของตัวเอง
                      width: width * 0.14,
                      height: width * 0.14,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: width * 0.14,
                        height: width * 0.14,
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.person, color: Colors.grey),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'ศึกษาโดย', // TODO
                    style: TextStyle(fontSize: width * 0.02),
                  ),
                  Text(
                    'ชาริษา วงษ์พิลา 6952D10023', // TODO: ใส่ชื่อและรหัสของตัวเอง
                    style: TextStyle(fontSize: width * 0.02),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}