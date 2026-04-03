import 'package:cetms_app/views/ticket/ticket_generate.dart';
import 'package:cetms_app/views/ticket/visitor_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../controllers/group_ticketing_controller.dart';
import '../../resources/styles/colors.dart';

class GroupTicketing extends StatelessWidget {
  const GroupTicketing({super.key});

  @override
  Widget build(BuildContext context) {
    final GroupTicketingController controller = Get.put(GroupTicketingController());
    final Size size = MediaQuery.of(context).size;
    final double horizontalPadding = size.width * 0.04;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: _buildAppBar(context, size),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: size.height * 0.02),
            _buildGroupTicketingCard(controller, size, horizontalPadding),
            SizedBox(height: size.height * 0.02),
           TicketGenerate(),
            VisitorDetails(),
            SizedBox(height: size.height * 0.02),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, Size size) {
    return AppBar(
      elevation: 0,
      backgroundColor: AppColour.archaeologyColor,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
        onPressed: () {
          HapticFeedback.lightImpact();
          Navigator.of(context).pop();
        },
        splashRadius: 24,
        tooltip: 'Back',
      ),
      centerTitle: true,
      title: Text(
        'Ticket Sale',
        style: TextStyle(
          color: Colors.white,
          fontSize: size.width * 0.045,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
  Widget _buildGroupTicketingCard(
      GroupTicketingController controller,
      Size size,
      double horizontalPadding,
      ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Card(
        elevation: 4,
        shadowColor: AppColour.archaeologyColor.withValues(alpha:0.2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [
                AppColour.rare2Color,
                AppColour.rare2Color.withValues(alpha:0.8),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: EdgeInsets.all(size.width * 0.045),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColour.archaeologyColor.withValues(alpha:0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.people_alt_outlined,
                      color: AppColour.archaeologyColor,
                      size: size.width * 0.06,
                    ),
                  ),
                  SizedBox(width: size.width * 0.03),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Group Ticketing",
                          style: TextStyle(
                            fontSize: size.width * 0.048,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: size.height * 0.003),
                        Text(
                          "Select your preference",
                          style: TextStyle(
                            fontSize: size.width * 0.035,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.025),
              Obx(() => _buildOptionButtons(controller, size)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionButtons(GroupTicketingController controller, Size size) {
    return Row(
      children: [
        Expanded(
          child: _buildOptionButton(
            label: 'Yes',
            isSelected: controller.selectedOption.value == 'Yes',
            onTap: () {
              HapticFeedback.selectionClick();
              controller.updateSelectedOption('Yes');
            },
            size: size,
          ),
        ),
        SizedBox(width: size.width * 0.03),
        Expanded(
          child: _buildOptionButton(
            label: 'No',
            isSelected: controller.selectedOption.value == 'No',
            onTap: () {
              HapticFeedback.selectionClick();
              controller.updateSelectedOption('No');
            },
            size: size,
          ),
        ),
      ],
    );
  }

  Widget _buildOptionButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    required Size size,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        splashColor: AppColour.archaeologyColor.withValues(alpha:0.2),
        highlightColor: AppColour.archaeologyColor.withValues(alpha:0.1),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          padding: EdgeInsets.symmetric(
            vertical: size.height * 0.018,
            horizontal: size.width * 0.04,
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColour.archaeologyColor
                : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected
                  ? AppColour.archaeologyColor
                  : Colors.grey[300]!,
              width: 2,
            ),
            boxShadow: isSelected
                ? [
              BoxShadow(
                color: AppColour.archaeologyColor.withValues(alpha:0.3),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ]
                : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: size.width * 0.05,
                height: size.width * 0.05,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? Colors.white
                      : Colors.transparent,
                  border: Border.all(
                    color: isSelected
                        ? Colors.white
                        : Colors.grey[400]!,
                    width: 2,
                  ),
                ),
                child: isSelected
                    ? Icon(
                  Icons.check,
                  color: AppColour.archaeologyColor,
                  size: size.width * 0.035,
                )
                    : null,
              ),
              SizedBox(width: size.width * 0.025),
              Text(
                label,
                style: TextStyle(
                  fontSize: size.width * 0.042,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}