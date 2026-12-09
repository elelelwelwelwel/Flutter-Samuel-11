import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/ticket_controller.dart';

class TicketPage extends StatelessWidget {
  TicketPage({super.key});

  final TicketController controller = Get.put(TicketController());
  final TextEditingController qtyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Pembelian & Perhitungan')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Menampilkan info tiket yang dipilih
            Obx(() => Text(
                  'Pilihan: ${controller.selectedTicketName.value} (Rp ${controller.ticketPrice.value.toStringAsFixed(0)})',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                )),
            const SizedBox(height: 16),

            // Input Jumlah Tiket
            TextField(
              controller: qtyController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jumlah Tiket',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Label Pilihan Diskon
            const Text(
              'Pilih Diskon:',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Menggunakan tombol biasa / OutlinedButton yang disusun berderet
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(
                  onPressed: () => controller.selectedDiscount.value = 0.0,
                  child: const Text('0%'),
                ),
                OutlinedButton(
                  onPressed: () => controller.selectedDiscount.value = 10.0,
                  child: const Text('10%'),
                ),
                OutlinedButton(
                  onPressed: () => controller.selectedDiscount.value = 20.0,
                  child: const Text('20%'),
                ),
                OutlinedButton(
                  onPressed: () => controller.selectedDiscount.value = 50.0,
                  child: const Text('50%'),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Menampilkan info diskon yang sedang aktif
            Obx(() => Text(
                  'Diskon terpilih: ${controller.selectedDiscount.value.toInt()}%',
                  style: const TextStyle(fontSize: 13, color: Colors.grey, fontStyle: FontStyle.italic),
                )),
            const SizedBox(height: 16),

            // Tombol Hitung Total
            ElevatedButton(
              onPressed: () {
                int qty = int.tryParse(qtyController.text) ?? 0;
                controller.calculateTicket(qty, controller.selectedDiscount.value);
              },
              child: const Text('Hitung Total Pembayaran'),
            ),
            const SizedBox(height: 24),
            const Divider(),

            // Rincian Hasil Perhitungan
            const Text(
              'Rincian Pembayaran:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Obx(() => Text('Subtotal: Rp ${controller.subtotal.value.toStringAsFixed(0)}')),
            Obx(() => Text('Diskon (${controller.selectedDiscount.value.toInt()}%): -Rp ${controller.discountAmount.value.toStringAsFixed(0)}')),
            Obx(() => Text('Pajak Layanan (5%): Rp ${controller.taxAmount.value.toStringAsFixed(0)}')),
            Obx(() => Text('PPN (11%): Rp ${controller.ppnAmount.value.toStringAsFixed(0)}')),
            const Divider(),
            Obx(() => Text(
                  'Total Akhir: Rp ${controller.grandTotal.value.toStringAsFixed(0)}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
                )),
          ],
        ),
      ),
    );
  }
}