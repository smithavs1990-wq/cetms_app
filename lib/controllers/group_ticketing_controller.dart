import 'package:get/get.dart';

class GroupTicketingController extends GetxController {
  var selectedOption = 'No'.obs;

  void updateSelectedOption(String? value) {
    if (value != null) {
      selectedOption.value = value;
    }
  }
}
