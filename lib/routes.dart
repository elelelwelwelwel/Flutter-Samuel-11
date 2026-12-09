import 'package:fluttertest/login_page.dart';
import 'package:fluttertest/menu/home_page.dart';
import 'package:fluttertest/pages/confirmreg_page.dart';
import 'package:fluttertest/pages/detailmakanan_page.dart';
import 'package:fluttertest/pages/home_page.dart';
import 'package:fluttertest/pages/listmakanan_page.dart';
import 'package:fluttertest/pages/login_page.dart';
import 'package:fluttertest/pages/main_menu_page.dart';
import 'package:fluttertest/pages/menu_drawer_page.dart';
import 'package:fluttertest/pages/registration_page.dart';
import 'package:fluttertest/pages/login_clone_page.dart';
import 'package:fluttertest/pages/ticket_page.dart';
import 'package:get/get.dart';

class Routes {
  static const String registration = "/registration";
  static const String confirm_registration = "/confirm_registration";
  static const String list_makanan = "/list_makanan";
  static const String detail_makanan = "/detail_makanan";
  static const String main_menu = "/main_menu";
  static const String menu_drawer = "/menu_drawer";
  static const String login_clone = "/login_clone";
  static const String login_ticket = "/login";
  static const String home = "/home";
  static const String ticket = "/ticket";

  static final myPages = [
    GetPage(name: registration, page: () => RegistrationPage()),
    GetPage(name: confirm_registration, page: () => ConfirmRegPage()),
    GetPage(name: list_makanan, page: () => ListMakananPage()),
    GetPage(name: detail_makanan, page: () => DetailMakananPage()),
    GetPage(name: main_menu, page: () => MainMenuPage()),
    GetPage(name: menu_drawer, page: () => MenuDrawerPage()),
    GetPage(name: login_clone, page: () => LoginClonePage()),
    GetPage(name: login_ticket, page: () => LoginPageTicket()),
    GetPage(name: home, page: () => HomePageTicket()),
    GetPage(name: ticket, page: () => TicketPage()),
  ];
}
