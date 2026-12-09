import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/ticket_controller.dart';

class LoginPageTicket extends StatelessWidget {
  LoginPageTicket({super.key});

  // Hubungkan ke TicketController
  final TicketController controller = Get.put(TicketController());
  
  // Text controller untuk input form
  final TextEditingController userController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login E-Commerce Tiket')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: userController,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password (coba: admin123)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // Panggil fungsi login dari controller
                controller.login(userController.text, passController.text);
              },
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}