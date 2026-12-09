import 'package:get/get.dart';
import '../routes.dart';

class TicketController extends GetxController {
  // Login logic dengan password admin123
  void login(String username, String password) {
    if (username == 'admin' && password == 'admin123') {
      Get.offNamed(Routes.home);
    } else {
      Get.snackbar(
        'Login Gagal',
        'Username atau password salah. Silakan coba lagi.',
      );
    }
  }

  var selectedTicketName = 'Tiket Reguler'.obs;
  var ticketPrice = 50000.0.obs;

  var selectedDiscount = 0.0.obs;

  var quantity = 0.obs;
  var subtotal = 0.0.obs;
  var discountAmount = 0.0.obs;
  var taxAmount = 0.0.obs; 
  var ppnAmount = 0.0.obs;
  var grandTotal = 0.0.obs;

  void selectTicket(String name, double price) {
    selectedTicketName.value = name;
    ticketPrice.value = price;
  }

  void calculateTicket(int qty, double discountPercent) {
    quantity.value = qty;
    selectedDiscount.value = discountPercent;
    
    subtotal.value = ticketPrice.value * qty;
    
    discountAmount.value = subtotal.value * (discountPercent / 100);
    double afterDiscount = subtotal.value - discountAmount.value;

    taxAmount.value = afterDiscount * 0.05;
    ppnAmount.value = afterDiscount * 0.11; 

    grandTotal.value = afterDiscount + taxAmount.value + ppnAmount.value;
  }
}