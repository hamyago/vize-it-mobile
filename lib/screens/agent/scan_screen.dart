import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../config/theme.dart';

class AgentScanScreen extends StatefulWidget {
  const AgentScanScreen({super.key});

  @override
  State<AgentScanScreen> createState() => _AgentScanScreenState();
}

class _AgentScanScreenState extends State<AgentScanScreen> {
  final MobileScannerController _controller = MobileScannerController();
  bool _scanning = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) async {
    if (!_scanning) return;
    final barcode = capture.barcodes.first;
    if (barcode.rawValue == null) return;

    setState(() => _scanning = false);
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('QR Scanné'),
        content: Text(barcode.rawValue!.substring(0, 50) + '...'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() => _scanning = true);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan QR')),
      body: Column(
        children: [
          Expanded(
            child: MobileScanner(controller: _controller, onDetect: _onDetect),
          ),
          Container(
            padding: const EdgeInsets.all(24),
            color: VizeTheme.surface,
            child: Column(
              children: [
                const Icon(Icons.qr_code_scanner, size: 48, color: VizeTheme.primary),
                const SizedBox(height: 8),
                const Text(
                  'Scannez le QR code du visiteur',
                  style: TextStyle(fontSize: 14, color: VizeTheme.textSecondary),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () => _controller.toggleTorch(),
                  icon: const Icon(Icons.flashlight_on),
                  label: const Text('Lampe torche'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
