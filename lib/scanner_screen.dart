import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  var selectedButton = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Column(
        children: [
          Expanded(child: Placeholder()),
          Container(
            padding: EdgeInsets.symmetric(vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 25,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      selectedButton = 0;
                      print(selectedButton);
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedButton == 0
                        ? theme.colorScheme.primary
                        : Colors.grey[300],
                    foregroundColor: selectedButton == 0
                        ? Colors.white
                        : Colors.black,
                  ),
                  icon: Icon(Icons.people),
                  label: Text("Scan All"),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      selectedButton = 1;
                    });
                    print(selectedButton);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedButton == 1
                        ? theme.colorScheme.primary
                        : Colors.grey[300],
                    foregroundColor: selectedButton == 1
                        ? Colors.white
                        : Colors.black,
                  ),
                  icon: Icon(Icons.person),
                  label: Text("Scan One"),
                ),
                ElevatedButton(
                  onPressed: () => print('Fetch pressed'),
                  child: Text('Fetch sample data'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Scanner extends StatelessWidget {
  const Scanner({super.key});

  @override
  Widget build(BuildContext context) {
    return (MobileScanner(
      onDetect: (result) {
        print(result.barcodes.first.rawValue);
      },
    ));
  }
}
