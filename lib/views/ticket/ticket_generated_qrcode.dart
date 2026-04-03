import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:get/get.dart';
import '../../controllers/ticket_dup_api_call.dart';
class TicketView extends StatelessWidget {
  const TicketView({super.key});
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final controller = Get.find<TicketController>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Obx(() {
          final ticket = controller.ticketData.value;
          if (ticket == null) {
            return const CircularProgressIndicator();
          }
          return 
            SingleChildScrollView(
              child: Container(
              width: width * 0.9,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Logos
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: width * 0.2,
                        child: Image.asset('assets/images/gok_logo.png', fit: BoxFit.contain,color: Colors.black,),
                      ),
                      SizedBox(
                        width: width * 0.2,
                        child: Image.asset('assets/images/archaeology_logo.png', fit: BoxFit.contain),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(ticket.governmentNameEnglish ?? "GOVERNMENT OF KERALA", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(
                    "${ticket.departmentNameEnglish ?? ''}\n${ticket.museumNameEnglish ?? ''}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Text(ticket.governmentNameMalayalam ?? "", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(
                    "${ticket.departmentNameMalayalam ?? ''}\n${ticket.museumNameMalayalam ?? ''}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12),
                  ),
                  const Divider(thickness: 1, height: 20),
                  _buildInfoRow("Ticket Valid Date", ticket.currentDate ?? ''),
                  _buildInfoRow("Ticket Number", ticket.ticketNumber ?? ''),
                  _buildInfoRow("Ticket Issued On", ticket.ticketIssuedOn ?? ''),
                  const SizedBox(height: 12),
                  Table(
                    border: TableBorder.all(),
                    columnWidths: const {
                      0: FlexColumnWidth(2),
                      1: FlexColumnWidth(1),
                      2: FlexColumnWidth(1),
                      3: FlexColumnWidth(1),
                    },
                    children: [
                      const TableRow(
                        decoration: BoxDecoration(color: Colors.grey),
                        children: [
                          Padding(padding: EdgeInsets.all(4), child: Text("Ticket", style: TextStyle(fontWeight: FontWeight.bold))),
                          Padding(padding: EdgeInsets.all(4), child: Text("Rate", style: TextStyle(fontWeight: FontWeight.bold))),
                          Padding(padding: EdgeInsets.all(4), child: Text("Qty", style: TextStyle(fontWeight: FontWeight.bold))),
                          Padding(padding: EdgeInsets.all(4), child: Text("Amount", style: TextStyle(fontWeight: FontWeight.bold))),
                        ],
                      ),
                      for (int i = 0; i < (ticket.ticketTypes?.length ?? 0); i++)
                        TableRow(
                          children: [
                            Padding(padding: const EdgeInsets.all(4), child: Text(ticket.ticketTypes![i])),
                            Padding(padding: const EdgeInsets.all(4), child: Text("₹${ticket.ticketRates![i]}")),
                            Padding(padding: const EdgeInsets.all(4), child: Text("${ticket.ticketQuantity![i]}")),
                            Padding(padding: const EdgeInsets.all(4), child: Text("₹${ticket.ticketTotals![i]}")),
                          ],
                        ),
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.grey),
                        children: [
                          const Padding(padding: EdgeInsets.all(4), child: Text("Grand Total", style: TextStyle(fontWeight: FontWeight.bold))),
                          const Padding(padding: EdgeInsets.all(4), child: Text("")),
                          const Padding(padding: EdgeInsets.all(4), child: Text("")),
                          Padding(
                            padding: const EdgeInsets.all(4),
                            child: Text("₹${ticket.grandTotalAmount ?? ''}", style: const TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  QrImageView(
                    data: ticket.qrCodeData ?? '',
                    version: QrVersions.auto,
                    size: width * 0.4,
                  ),
                  const SizedBox(height: 8),
                  Text(ticket.displaySign ?? ''),
                  const SizedBox(height: 12),
                  if (controller.isPrintNeeded.value)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: width * 0.2,
                        child: Image.asset('assets/images/cdti_logo.png', fit: BoxFit.contain),
                      ),
                      const SizedBox(width: 20),
                      SizedBox(
                        width: width * 0.2,
                        child: Image.asset('assets/images/duk_logo.png', fit: BoxFit.contain),
                      ),
                    ],
                  ),
                ],
              ),
                        ),
            );
        }),
      ),
    );
  }
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold))),
          Expanded(flex: 4, child: Text(value)),
        ],
      ),
    );
  }

}
