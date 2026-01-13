import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:http/http.dart' as http;
import 'package:tickethub_scanner/dto/ticket.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  // 0 = Scan All (true), 1 = Scan One (false)
  int selectedButton = 0;
  String? _latestTicketId;
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                //Scanner
                Positioned.fill(
                  child: MobileScanner(
                    onDetect: (capture) {
                      final List<Barcode> barcodes = capture.barcodes;
                      if (barcodes.isNotEmpty) {
                        _latestTicketId = barcodes.first.rawValue;
                      }
                    },
                  ),
                ),
                
                // Scan Button
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: ElevatedButton.icon(
                      onPressed: _handleScan,
                      icon: const Icon(Icons.camera_alt_rounded, size: 35),
                      label: const Text(
                        'Scan Ticket',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Pair of buttons
          Container(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () => setState(() => selectedButton = 0),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedButton == 0
                        ? theme.colorScheme.primary
                        : Colors.grey[300],
                    foregroundColor: selectedButton == 0
                        ? Colors.white
                        : Colors.black,
                  ),
                  icon: const Icon(Icons.people),
                  label: const Text("Scan All"),
                ),
                const SizedBox(width: 25),
                ElevatedButton.icon(
                  onPressed: () => setState(() => selectedButton = 1),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedButton == 1
                        ? theme.colorScheme.primary
                        : Colors.grey[300],
                    foregroundColor: selectedButton == 1
                        ? Colors.white
                        : Colors.black,
                  ),
                  icon: const Icon(Icons.person),
                  label: const Text("Scan One"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleScan() async {
    if (_isProcessing) return;
    if (_latestTicketId == null) {
      print("No QR code detected yet. Point camera at a ticket.");
      return;
    }

    setState(() => _isProcessing = true);

    try {
      final bool markAll = (selectedButton == 0);

      print("Processing Ticket: $_latestTicketId (Mark All: $markAll)...");
      
      Ticket ticket = await updateTicket(_latestTicketId!, markAll);
      
      print("Ticket updated succesfully:");
      print("ID: ${ticket.id}");
      print("Status: ${ticket.status}");
      print("Client: ${ticket.client.username}");
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Ticket ${ticket.id} processed successfully!")),
        );
      }

    } catch (e) {
      print("Error updating ticket: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  Future<Ticket> updateTicket(String ticketId, bool markAll) async {
    final res = await http.put(
      Uri.parse('http://192.168.1.40:8080/api/tickets/mark_tickets'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, dynamic>{
        'ticketId': ticketId,
        'markAll': markAll,
      }),
    );

    if (res.statusCode == 200) {
      return Ticket.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
    } else {
      throw Exception('Failed to load ticket: ${res.statusCode}');
    }
  }
}