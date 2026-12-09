import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/ticket_controller.dart';
import '../routes.dart';

class HomePageTicket extends StatelessWidget {
  HomePageTicket({super.key});

  final TicketController controller = Get.put(TicketController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pilih Kategori Tiket')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'Silakan pilih salah satu opsi tiket di bawah:',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          

          Card(
            child: ListTile(
              title: const Text('Tiket Reguler'),
              subtitle: const Text('Harga: Rp 50.000'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                controller.selectTicket('Tiket Reguler', 50000.0);
                Get.toNamed(Routes.ticket);
              },
            ),
          ),
          const SizedBox(height: 8),

          Card(
            child: ListTile(
              title: const Text('Tiket VIP'),
              subtitle: const Text('Harga: Rp 100.000'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                controller.selectTicket('Tiket VIP', 100000.0);
                Get.toNamed(Routes.ticket);
              },
            ),
          ),
          const SizedBox(height: 8),

          Card(
            child: ListTile(
              title: const Text('Tiket VVIP'),
              subtitle: const Text('Harga: Rp 200.000'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                controller.selectTicket('Tiket VVIP', 200000.0);
                Get.toNamed(Routes.ticket);
              },
            ),
          ),
          const SizedBox(height: 8),

          Card(
            child: ListTile(
              title: const Text('Tiket Festival'),
              subtitle: const Text('Harga: Rp 150.000'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                controller.selectTicket('Tiket Festival', 150000.0);
                Get.toNamed(Routes.ticket);
              },
            ),
          ),
        ],
      ),
    );
  }
}