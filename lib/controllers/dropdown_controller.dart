import 'package:get/get.dart';

class DropdownController extends GetxController {
  var selectedCountry = ''.obs;
  var selectedState = ''.obs;
  var selectedDistrict = ''.obs;
  var states = <String>[].obs;
  var districtItems = <String>[].obs;
  var selectedIdProof = ''.obs;
  void updateStates(String country) {
    if (country == 'India') {
      states.assignAll(['Karnataka', 'Tamil Nadu', 'Kerala']);
    } else {
      selectedState.value = 'Outside India';
      districtItems.assignAll(['Outside India']);// Clear states when "Outside India" is selected
    }
    selectedState.value = ''; // Reset selected state
  }
  void updateDistricts(String state) {
    selectedState.value = state;
    if (state == 'Kerala') {
      districtItems.value = [
        'Thiruvananthapuram',
        'Kollam',
        'Pathanamthitta',
        'Alappuzha',
        'Kottayam',
        'Idukki',
        'Ernakulam',
        'Thrissur',
        'Palakkad',
        'Malappuram',
        'Kozhikode',
        'Wayanad',
        'Kannur',
        'Kasaragod',
        'Kanniyakumari',
        'Tenkasi',
      ];
      selectedDistrict.value = '';
    } else {
      districtItems.value = ['Outside Kerala'];
    }
  }
}

