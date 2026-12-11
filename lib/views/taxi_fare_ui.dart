import 'package:flutter/material.dart';

class TaxiFareUi extends StatefulWidget {
  const TaxiFareUi({super.key});

  @override
  State<TaxiFareUi> createState() => _TaxiFareUiState();
}

class _TaxiFareUiState extends State<TaxiFareUi> {
  final TextEditingController _distanceCtrl = TextEditingController();
  final TextEditingController _timeCtrl = TextEditingController();

  double _fare = 0.0;

  // อัตราค่าโดยสาร (ปรับตามสูตรของอาจารย์ได้ที่นี่)
  // ตัวอย่างในรูป: 25 กม. + ติด 7 นาที = 169.00 บาท
  static const double _startFare = 30; // ค่าแรกเข้า
  static const double _ratePerKm = 5; // บาท/กิโลเมตร
  static const double _ratePerMinute = 2; // บาท/นาที (รถติด)

  static const Color _amber = Color(0xFFFFC107);

  @override
  void dispose() {
    _distanceCtrl.dispose();
    _timeCtrl.dispose();
    super.dispose();
  }

  void _showWarning() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFFF44336),
        behavior: SnackBarBehavior.fixed,
        duration: const Duration(seconds: 2),
        content: const Row(
          children: [
            Icon(Icons.warning, color: Colors.amber, size: 16),
            SizedBox(width: 8),
            Text(
              'กรุณากรอกข้อมูลให้ครบถ้วน',
              style: TextStyle(color: Colors.white, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  void _calculate() {
    FocusScope.of(context).unfocus();

    final double? distance = double.tryParse(_distanceCtrl.text.trim());
    final double? minutes = double.tryParse(_timeCtrl.text.trim());

    if (distance == null || minutes == null) {
      _showWarning();
      return;
    }

    setState(() {
      _fare = _startFare + (distance * _ratePerKm) + (minutes * _ratePerMinute);
    });
  }

  void _cancel() {
    FocusScope.of(context).unfocus();
    setState(() {
      _distanceCtrl.clear();
      _timeCtrl.clear();
      _fare = 0.0;
    });
  }

  Widget _buildTextField(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(fontSize: 12),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 11, color: Colors.black54),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide(color: Colors.grey.shade600),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: _amber, width: 1.5),
        ),
      ),
    );
  }

  Widget _buildButton(String text, Color color, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 36,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFFEF7FF),
      appBar: AppBar(
        backgroundColor: _amber,
        centerTitle: true,
        title: const Text(
          'Taxi Fare',
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                'assets/images/profile.png',
                width: width * 0.4,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.local_taxi,
                  size: width * 0.25,
                  color: _amber,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text(
                'คำนวณค่าโดยสารแท็กซี่',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'ระยะทาง (กิโลเมตร) 🛣️',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            _buildTextField(_distanceCtrl, 'กรุณากรอกระยะทาง'),
            const SizedBox(height: 14),
            const Text(
              'เวลารถติด (นาที) ⏰',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            _buildTextField(_timeCtrl, 'กรุณากรอกเวลารถติด'),
            const SizedBox(height: 16),
            _buildButton('คำนวณค่าโดยสาร', _amber, _calculate),
            const SizedBox(height: 10),
            _buildButton('ยกเลิก', Colors.grey.shade500, _cancel),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: const Color(0xFFFFECB3),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  const Text(
                    'ค่าโดยสารแท็กซี่',
                    style: TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _fare.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'บาท',
                    style: TextStyle(fontSize: 12),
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