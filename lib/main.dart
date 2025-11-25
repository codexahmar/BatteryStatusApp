import 'package:flutter/material.dart';
import 'package:battery_plus/battery_plus.dart';

void main() {
  runApp(const BatteryApp());
}

class BatteryApp extends StatelessWidget {
  const BatteryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Battery Info App",

      home: const BatteryHomePage(),
    );
  }
}

class BatteryHomePage extends StatefulWidget {
  const BatteryHomePage({super.key});

  @override
  State<BatteryHomePage> createState() => _BatteryHomePageState();
}

class _BatteryHomePageState extends State<BatteryHomePage> {
  final Battery _battery = Battery();

  int batteryLevel = 0;
  BatteryState batteryState = BatteryState.unknown;

  @override
  void initState() {
    super.initState();
    _loadBatteryInfo();

    // Listen for real-time changes
    _battery.onBatteryStateChanged.listen((state) {
      setState(() => batteryState = state);
    });
  }

  /// Load battery info
  Future<void> _loadBatteryInfo() async {
    final level = await _battery.batteryLevel;
    final state = await _battery.batteryState;

    setState(() {
      batteryLevel = level;
      batteryState = state;
    });
  }

  /// Battery icon based on state & level
  IconData _batteryIcon() {
    if (batteryState == BatteryState.charging)
      return Icons.battery_charging_full;
    if (batteryLevel >= 90) return Icons.battery_full;
    if (batteryLevel >= 60) return Icons.battery_6_bar;
    if (batteryLevel >= 30) return Icons.battery_3_bar;
    return Icons.battery_alert;
  }

  /// Battery color based on level
  Color _batteryColor() {
    if (batteryLevel >= 60) return Colors.green;
    if (batteryLevel >= 30) return Colors.orange;
    return Colors.red;
  }

  /// Battery state text
  String _batteryStateText() {
    switch (batteryState) {
      case BatteryState.charging:
        return "Charging";
      case BatteryState.full:
        return "Fully Charged";
      case BatteryState.discharging:
        return "Discharging";
      default:
        return "Unknown";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Battery Info",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 50),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(_batteryIcon(), size: 80, color: _batteryColor()),
                  const SizedBox(height: 16),
                  Text(
                    "$batteryLevel%",
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: _batteryColor(),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Battery Level",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _batteryStateText(),
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Colors.blueAccent,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Charging Status",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),

            const Spacer(),

            GestureDetector(
              onTap: _loadBatteryInfo,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xff4A00E0), Color(0xff8E2DE2)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.refresh, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      "Refresh Status",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
