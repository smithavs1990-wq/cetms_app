import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  final currentIndex = 0.obs;
  late final String name;
  late final String office;
  late final String rolename;
  late final int officeId;
  late final String ticketSoldToday;
  late final String visitorsToday;
  late final String revenueToday;
  late final String lastUpdatedAt;
  var isExpanded1 = false.obs;
  var selectedState = ''.obs;
  var selectedDistrict = ''.obs;
  var selectedIdProof = ''.obs;
  TextEditingController nameController1 = TextEditingController();
  TextEditingController emailController1 = TextEditingController();
  TextEditingController phoneController1 = TextEditingController();
  TextEditingController idProofController = TextEditingController();
  List<String> stateList = ['Province 1', 'Province 2', 'Province 3'];
  List<String> idProofTypes = ['Passport', 'Aadhar Card', 'Pancard', 'Voters ID'];
  @override
  void onInit() {
    super.onInit();
   final arguments = Get.arguments as Map<String, dynamic>;
    name = arguments['name'];
    office = arguments['office'];
    rolename = arguments['role'];
    officeId = arguments['officeId'];
    ticketSoldToday=arguments['ticketSoldToday'].toString();
    visitorsToday=arguments['visitorsToday'].toString();
    revenueToday=arguments['revenueToday'].toString();
    lastUpdatedAt=arguments['lastUpdatedAt'].toString();
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() {
      currentIndex.value = tabController.index;
   });
  }
  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}