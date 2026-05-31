import 'package:get/get.dart';

class CustomDrawerController extends GetxController {
  // Observable boolean to track drawer's open/close state
  var isDrawerOpen = false.obs;

  // Function to toggle the drawer state
  void toggleDrawer() {
    isDrawerOpen.value = !isDrawerOpen.value;
  }

  // Function to close the drawer
  void closeDrawer() {
    isDrawerOpen.value = false;
  }
}
