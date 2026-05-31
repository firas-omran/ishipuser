import 'package:get/get.dart';
import 'package:ishipuserapp/pages/Car/binding.dart';
import 'package:ishipuserapp/pages/Car/index.dart';
import 'package:ishipuserapp/pages/add_car/binding.dart';
import 'package:ishipuserapp/pages/add_car/index.dart';
import 'package:ishipuserapp/pages/forget_password/binding.dart';
import 'package:ishipuserapp/pages/forget_password/index.dart';
import 'package:ishipuserapp/pages/home/binding.dart';
import 'package:ishipuserapp/pages/home/index.dart';
import 'package:ishipuserapp/pages/inventory_details/binding.dart';
import 'package:ishipuserapp/pages/inventory_details/index.dart';
import 'package:ishipuserapp/pages/invoice/binding.dart';
import 'package:ishipuserapp/pages/invoice/index.dart';
import 'package:ishipuserapp/pages/login/binding.dart';
import 'package:ishipuserapp/pages/login/index.dart';
import 'package:ishipuserapp/pages/personal_info/binding.dart';
import 'package:ishipuserapp/pages/personal_info/index.dart';
import 'package:ishipuserapp/pages/profile/binding.dart';
import 'package:ishipuserapp/pages/profile/index.dart';
import 'package:ishipuserapp/pages/settings/binding.dart';
import 'package:ishipuserapp/pages/settings/index.dart';
import 'package:ishipuserapp/pages/shipment/binding.dart';
import 'package:ishipuserapp/pages/shipment/index.dart';
import 'package:ishipuserapp/pages/shipment_details/binding.dart';
import 'package:ishipuserapp/pages/shipment_details/index.dart';
import 'package:ishipuserapp/pages/splash/binding.dart';
import 'package:ishipuserapp/pages/splash/index.dart';

abstract class AppRouting {
  static List<GetPage> routes() => [
        GetPage(
            name: Pages.Splash.value,
            page: () => SplashPage(),
            binding: SplashPageBinding()),
        GetPage(
          name: Pages.Home.value,
          page: () => HomePage(),
          binding: HomePageBinding(),
        ),
        GetPage(
            name: Pages.Login.value,
            page: () => LoginPage(),
            binding: LoginPageBinding()),
        GetPage(
            name: Pages.Profile.value,
            page: () => ProfilePage(),
            binding: ProfilePageBinding()),
        GetPage(
            name: Pages.PersonalInfo.value,
            page: () => PersonalInfoPage(),
            binding: PersonalInfoPageBinding()),
        GetPage(
            name: Pages.Settings.value,
            page: () => SettingsPage(),
            binding: SettingsPageBinding()),
        GetPage(
            name: Pages.ForgetPassword.value,
            page: () => ForgetPasswordPage(),
            binding: ForgetPasswordPageBinding()),
        GetPage(
            name: Pages.DetailsInventory.value,
            page: () => DetailsInventoryPage(),
            binding: DetailsInventoryPageBinding()),
        GetPage(
            name: Pages.DetailsShipment.value,
            page: () => DetailsShipmentPage(),
            binding: DetailsShipmentPageBinding()),
        GetPage(
            name: Pages.AddCar.value,
            page: () => AddCarPage(),
            binding: AddCarPageBinding()),
        GetPage(
            name: Pages.Car.value,
            page: () => CarPage(),
            binding: CarPageBinding()),
        GetPage(
            name: Pages.Shipment.value,
            page: () => ShipmentPage(),
            binding: ShipmentPageBinding()),
        GetPage(
            name: Pages.Invoice.value,
            page: () => InvoicePage(),
            binding: InvoicePageBinding()),
      ];
}

enum Pages {
  Login,
  Splash,
  Home,
  Profile,
  PersonalInfo,
  Settings,
  ForgetPassword,
  Invintory,
  DetailsInventory,
  AddCar,
  AuctionPage,
  DetailsCar,
  CreateInventory,
  DetailsShipment,
  UpdateInventory,
  AddImageToCar,
  Container,
  DetailsContainer,
  AddImageToContainer,
  SearchInventory,
  SearchContainer,
  PreparedLoadings,
  Dispatched,
  Draft,
  BarcodeScanner,
  Shipment,
  Car,
  Invoice,
}

extension PagesExtension on Pages {
  String get value {
    switch (this) {
      case Pages.Splash:
        return '/';
      case Pages.Home:
        return '/home';
      case Pages.Login:
        return '/login';
      case Pages.Settings:
        return '/settings';
      case Pages.Profile:
        return '/profile';
      case Pages.PersonalInfo:
        return '/personal_info';
      case Pages.ForgetPassword:
        return '/forget_password';
      case Pages.Invintory:
        return '/invintory';
      case Pages.DetailsInventory:
        return '/details_inventory';
      case Pages.DetailsShipment:
        return '/details_shipment';
      case Pages.AddCar:
        return '/add_car';
      case Pages.AuctionPage:
        return '/AuctionPage';
      case Pages.DetailsCar:
        return '/details_car';
      case Pages.CreateInventory:
        return '/create_inventory';
      case Pages.UpdateInventory:
        return '/update_inventory';
      case Pages.AddImageToCar:
        return '/add_image_to_car';
      case Pages.Container:
        return '/container';
      case Pages.DetailsContainer:
        return '/details_container';
      case Pages.AddImageToContainer:
        return '/add_image_to_container';
      case Pages.SearchInventory:
        return '/search_inventory';
      case Pages.SearchContainer:
        return '/search_container';
      case Pages.PreparedLoadings:
        return '/prepared_loadings';
      case Pages.Dispatched:
        return '/dispatched';
      case Pages.Draft:
        return '/draft';

      case Pages.BarcodeScanner:
        return '/barcode_scanner';
      case Pages.Car:
        return '/car_page';
      case Pages.Shipment:
        return '/shipment_page';
      case Pages.Invoice:
        return '/invoice_page';
      default:
        throw 'unnamed route';
    }
  }
}

abstract class Navigation {
  static Pages? getPage(String route) {
    switch (route) {
      case '/':
        return Pages.Splash;
      case '/home':
        return Pages.Home;
      case '/login':
        return Pages.Login;
      case '/settings':
        return Pages.Settings;
      case '/profile':
        return Pages.Profile;
      case '/personal_info':
        return Pages.PersonalInfo;
      case '/invintory':
        return Pages.Invintory;
      case '/details_inventory':
        return Pages.DetailsInventory;
      case '/details_shipment':
        return Pages.DetailsShipment;
      case '/add_car':
        return Pages.AddCar;
      case '/AuctionPage':
        return Pages.AuctionPage;

      case '/details_car':
        return Pages.DetailsCar;
      case '/create_inventory':
        return Pages.CreateInventory;
      case '/update_inventory':
        return Pages.UpdateInventory;
      case '/add_image_to_car':
        return Pages.AddImageToCar;
      case '/container':
        return Pages.Container;
      case '/details_container':
        return Pages.DetailsContainer;
      case '/add_image_to_container':
        return Pages.AddImageToContainer;
      case '/search_inventory':
        return Pages.SearchInventory;
      case '/search_container':
        return Pages.SearchContainer;

      case '/prepared_loadings':
        return Pages.PreparedLoadings;
      case '/dispatched':
        return Pages.Dispatched;
      case '/draft':
        return Pages.Draft;
      case '/barcode_scanner':
        return Pages.BarcodeScanner;
      case '/car_page':
        return Pages.Car;
      case '/shipment_page':
        return Pages.Shipment;
      case '/invoice_page':
        return Pages.Invoice;
      default:
        return null;
    }
  }
}
