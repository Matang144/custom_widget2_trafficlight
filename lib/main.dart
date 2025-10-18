import 'package:flutter/material.dart';

void main() => runApp(const TrafficLightApp());

class TrafficLightApp extends StatelessWidget {
  const TrafficLightApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ไฟจราจรของพี่จ๋า',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: const TrafficLightPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TrafficLightPage extends StatefulWidget {
  const TrafficLightPage({super.key});

  @override
  State<TrafficLightPage> createState() => _TrafficLightPageState();
}

enum Light { red, yellow, green }

class _TrafficLightPageState extends State<TrafficLightPage> {
  // เริ่มต้นที่ไฟแดงสว่าง
  Light _current = Light.red;

  void _nextLight() {
    setState(() {
      _current = switch (_current) {
        Light.red => Light.yellow,
        Light.yellow => Light.green,
        Light.green => Light.red,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    const onOpacity = 1.0;
    const offOpacity = 0.3;
    const animDuration = Duration(milliseconds: 400);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ไฟจราจรของพี่จ่า'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ตัวโคมไฟจราจร
            Container(
              width: 140,
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [BoxShadow(blurRadius: 12, spreadRadius: 1)],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _TrafficBulb(
                    color: Colors.red,
                    opacity:
                        _current == Light.red ? onOpacity : offOpacity,
                    isOn: _current == Light.red,
                    duration: animDuration,
                    semanticsLabel: 'ไฟแดง',
                  ),
                  const SizedBox(height: 14),
                  _TrafficBulb(
                    color: Colors.yellow,
                    opacity:
                        _current == Light.yellow ? onOpacity : offOpacity,
                    isOn: _current == Light.yellow,
                    duration: animDuration,
                    semanticsLabel: 'ไฟเหลือง',
                  ),
                  const SizedBox(height: 14),
                  _TrafficBulb(
                    color: Colors.green,
                    opacity:
                        _current == Light.green ? onOpacity : offOpacity,
                    isOn: _current == Light.green,
                    duration: animDuration,
                    semanticsLabel: 'ไฟเขียว',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _nextLight,
              icon: const Icon(Icons.sync),
              label: const Text('เปลี่ยนไฟ'),
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                textStyle: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrafficBulb extends StatelessWidget {
  final Color color;
  final double opacity;
  final bool isOn;
  final Duration duration;
  final String semanticsLabel;

  const _TrafficBulb({
    required this.color,
    required this.opacity,
    required this.isOn,
    required this.duration,
    required this.semanticsLabel,
  });

  @override
  Widget build(BuildContext context) {
    // ใช้ AnimatedOpacity เพื่อให้ค่อย ๆ จาง/สว่าง
    return AnimatedOpacity(
      opacity: opacity,
      duration: duration,
      curve: Curves.easeInOut,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          // เติมแสงเรือง ๆ ตอนสว่าง
          boxShadow: [
            if (isOn)
              BoxShadow(
                color: color.withOpacity(0.6),
                blurRadius: 24,
                spreadRadius: 2,
              ),
          ],
        ),
        // ช่วยด้านการเข้าถึง (Accessibility)
        child: Semantics(
          label: semanticsLabel,
          selected: isOn,
        ),
      ),
    );
  }
}
