import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/dashboard_controller.dart';
import '../../controllers/log_out.dart';
import '../../controllers/ticket_dup_api_call.dart';
import '../../resources/styles/colors.dart';
import '../publication_sale/publication_sale.dart';
import '../ticket/group_ticketing.dart';

class ScreenDashboard extends StatefulWidget {
  const ScreenDashboard({super.key});
  @override
  State<ScreenDashboard> createState() => _ScreenDashboardState();
}

class _ScreenDashboardState extends State<ScreenDashboard>
    with SingleTickerProviderStateMixin {
  final TicketController ticketController = Get.put(TicketController());
  late TabController _tabController;
  bool isLoggingOut = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Check if user has access (only Ticket Attender has full access)
  bool _hasFullAccess() {
    final DashboardController controller = Get.find<DashboardController>();
    // Case-insensitive check and trim whitespace
    return controller.rolename.trim().toLowerCase() == 'ticket attender';
  }

  Future<void> _handleLogout() async {
    // Capture safe references BEFORE async gap
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);

    final shouldLogout = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Icon(
                Icons.logout_rounded,
                color: AppColour.archaeologyColor,
                size: 28,
              ),
              const SizedBox(width: 12),
              const Text('Confirm Logout'),
            ],
          ),
          content: const Text(
            'Are you sure you want to logout from your account?',
            style: TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColour.archaeologyColor,
                foregroundColor: Colors.white,
              ),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );

    if (shouldLogout != true) return;

    if (!mounted) return;

    setState(() => isLoggingOut = true);

    // Show loader dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation(
                    AppColour.archaeologyColor,
                  ),
                ),
                const SizedBox(height: 20),
                const Text('Logging out...'),
              ],
            ),
          ),
        ),
      ),
    );

    try {
      await AuthService.logout();

      if (!mounted) return;

      // Close loader dialog safely
      navigator.pop();

      // Navigate to login / root
      navigator.pushNamedAndRemoveUntil(
        '/login',
            (route) => false,
      );
    } catch (e) {
      if (!mounted) return;

      navigator.pop(); // close loader

      messenger.showSnackBar(
        SnackBar(
          content: const Text('Logout failed. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );

      setState(() => isLoggingOut = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.put(DashboardController());
    final media = MediaQuery.of(context).size;
    final isLargeScreen = media.width > 600;
    final hasAccess = _hasFullAccess();

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: _buildAppBar(media, isLargeScreen),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(
            horizontal: isLargeScreen ? media.width * 0.08 : media.width * 0.04,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: media.height * 0.02),
              _buildGradientCard(controller, media, isLargeScreen),

              // Show restriction message if user doesn't have access
              if (!hasAccess) ...[
                SizedBox(height: media.height * 0.03),
                _buildAccessDeniedCard(controller, media, isLargeScreen),
              ],

              // Show full functionality only for Ticket Attender
              if (hasAccess) ...[
                SizedBox(height: media.height * 0.02),
                _buildTabs(media, isLargeScreen),
                if (_tabController.index == 0)
                  _buildTicketActions(media, isLargeScreen)
                else
                  _buildPublicationActions(media, isLargeScreen),
              ],

              SizedBox(height: media.height * 0.02),
            ],
          ),
        ),
      ),
    );
  }

  // NEW: Access denied message card
  Widget _buildAccessDeniedCard(
      DashboardController controller,
      Size media,
      bool isLargeScreen,
      ) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 4,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(isLargeScreen ? media.width * 0.05 : media.width * 0.04),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [
              Colors.orange.shade50,
              Colors.red.shade50,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            // Icon
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.lock_outline,
                size: isLargeScreen ? 48 : 40,
                color: Colors.orange.shade700,
              ),
            ),

            SizedBox(height: media.height * 0.02),

            // Title
            Text(
              'Limited Access',
              style: TextStyle(
                fontSize: isLargeScreen ? 22 : media.width * 0.05,
                fontWeight: FontWeight.bold,
                color: Colors.orange.shade900,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: media.height * 0.015),

            // Message
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.orange.shade200,
                  width: 1.5,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'You do not have permission to access the dashboard features.',
                    style: TextStyle(
                      fontSize: isLargeScreen ? 16 : media.width * 0.04,
                      color: Colors.grey.shade800,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: media.height * 0.015),

                  // Role information
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.badge_outlined,
                          size: isLargeScreen ? 18 : 16,
                          color: Colors.orange.shade700,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Current Role: ${controller.rolename}',
                          style: TextStyle(
                            fontSize: isLargeScreen ? 14 : media.width * 0.035,
                            fontWeight: FontWeight.w600,
                            color: Colors.orange.shade900,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: media.height * 0.015),

                  // Required role
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: isLargeScreen ? 16 : 14,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Required Role: Ticket Attender',
                        style: TextStyle(
                          fontSize: isLargeScreen ? 13 : media.width * 0.032,
                          color: Colors.grey.shade600,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: media.height * 0.02),

            // Contact admin button (optional)
            OutlinedButton.icon(
              onPressed: () {
                HapticFeedback.lightImpact();
                // TODO: Add contact admin functionality
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text(
                      'Please contact your administrator for access.',
                    ),
                    backgroundColor: Colors.orange.shade700,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              icon: Icon(
                Icons.support_agent,
                size: isLargeScreen ? 20 : 18,
              ),
              label: Text(
                'Contact Administrator',
                style: TextStyle(
                  fontSize: isLargeScreen ? 15 : media.width * 0.038,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.orange.shade700,
                side: BorderSide(
                  color: Colors.orange.shade700,
                  width: 2,
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: isLargeScreen ? 24 : 20,
                  vertical: isLargeScreen ? 14 : 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(Size media, bool isLargeScreen) {
    return AppBar(
      elevation: 0,
      backgroundColor: AppColour.archaeologyColor,
      title: Text(
        'CeTMS Dashboard',
        style: TextStyle(
          color: AppColour.whiteColor,
          letterSpacing: 0.5,
          fontSize: isLargeScreen ? 24 : media.width * 0.045,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined, color: Colors.white),
          onPressed: () {
            HapticFeedback.lightImpact();
            // Add your notification action here
          },
          splashRadius: 24,
          tooltip: 'Notifications',
        ),
        PopupMenuButton<String>(
          icon: const Icon(Icons.account_circle, color: Colors.white),
          tooltip: 'Account Menu',
          offset: const Offset(0, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          onSelected: (value) {
            if (value == 'logout') {
              _handleLogout();
            }
          },
          itemBuilder: (BuildContext context) => [
            PopupMenuItem<String>(
              value: 'profile',
              child: Row(
                children: [
                  Icon(
                    Icons.person_outline,
                    color: Colors.grey[700],
                    size: 22,
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Profile',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
            PopupMenuItem<String>(
              value: 'settings',
              child: Row(
                children: [
                  Icon(
                    Icons.settings_outlined,
                    color: Colors.grey[700],
                    size: 22,
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Settings',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
            const PopupMenuDivider(),
            PopupMenuItem<String>(
              value: 'logout',
              child: Row(
                children: [
                  Icon(
                    Icons.logout_rounded,
                    color: Colors.red[700],
                    size: 22,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Logout',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.red[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(width: media.width * 0.02),
      ],
    );
  }

  Widget _buildGradientCard(
      DashboardController controller, Size media, bool isLargeScreen) {
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('EEEE, d MMM yyyy').format(now);
    String formattedTime = DateFormat('hh:mm a').format(now);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 8,
      shadowColor: AppColour.archaeologyColor.withValues(alpha: 0.3),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [AppColour.sandalColour, AppColour.archaeologyColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: EdgeInsets.all(
            isLargeScreen ? media.width * 0.05 : media.width * 0.04),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                Icons.museum_outlined,
                size: isLargeScreen ? 60 : 50,
                color: Colors.white,
              ),
            ),
            SizedBox(
                width: isLargeScreen ? media.width * 0.05 : media.width * 0.04),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.name,
                    style: TextStyle(
                      fontSize: isLargeScreen ? 24 : media.width * 0.055,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: media.height * 0.008),
                  _buildInfoRow(
                    Icons.business_outlined,
                    controller.office,
                    media,
                    isLargeScreen,
                  ),
                  SizedBox(height: media.height * 0.005),
                  _buildInfoRow(
                    Icons.badge_outlined,
                    controller.rolename,
                    media,
                    isLargeScreen,
                  ),
                  SizedBox(height: media.height * 0.008),
                  Wrap(
                    spacing: media.width * 0.02,
                    runSpacing: media.height * 0.005,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            size: isLargeScreen ? 16 : 14,
                            color: Colors.white70,
                          ),
                          SizedBox(width: media.width * 0.015),
                          Text(
                            formattedDate,
                            style: TextStyle(
                              fontSize:
                              isLargeScreen ? 14 : media.width * 0.035,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.access_time_outlined,
                            size: isLargeScreen ? 16 : 14,
                            color: Colors.white70,
                          ),
                          SizedBox(width: media.width * 0.015),
                          Text(
                            formattedTime,
                            style: TextStyle(
                              fontSize:
                              isLargeScreen ? 14 : media.width * 0.035,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
      IconData icon, String text, Size media, bool isLargeScreen) {
    return Row(
      children: [
        Icon(
          icon,
          size: isLargeScreen ? 18 : 16,
          color: Colors.white70,
        ),
        SizedBox(width: media.width * 0.015),
        Flexible(
          child: Text(
            text,
            style: TextStyle(
              fontSize: isLargeScreen ? 16 : media.width * 0.04,
              color: Colors.white,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildTabs(Size media, bool isLargeScreen) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12.0),
          ),
          padding: const EdgeInsets.all(4),
          child: TabBar(
            controller: _tabController,
            indicator: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              color: AppColour.archaeologyColor,
              boxShadow: [
                BoxShadow(
                  color: AppColour.archaeologyColor.withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            labelPadding: EdgeInsets.zero,
            dividerColor: Colors.transparent,
            tabs: [
              _buildTabItem('Ticket Sale', 0, isLargeScreen, media),
              _buildTabItem('Publication Sale', 1, isLargeScreen, media),
            ],
          ),
        ),
        SizedBox(height: media.height * 0.02),
        if (_tabController.index == 0)
          _buildTicketSale(media, isLargeScreen)
        else
          _buildPublicationSale(media, isLargeScreen),
      ],
    );
  }

  Widget _buildTabItem(
      String text, int index, bool isLargeScreen, Size media) {
    final isSelected = _tabController.index == index;
    return Tab(
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(vertical: isLargeScreen ? 16 : 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColour.archaeologyColor : Colors.transparent,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontSize: isLargeScreen ? 16 : media.width * 0.04,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildTicketSale(Size media, bool isLargeScreen) {
    final DashboardController controller = Get.find();
    return Column(
      children: [
        _buildStatCard(
          icon: Icons.confirmation_number_outlined,
          color: Colors.green,
          title: 'Tickets Sold',
          value: controller.ticketSoldToday,
          subtitle: 'Revenue: ₹${controller.revenueToday}',
          media: media,
          isLargeScreen: isLargeScreen,
        ),
        SizedBox(height: media.height * 0.015),
        _buildStatCard(
          icon: Icons.people_outline,
          color: Colors.orange,
          title: 'Visitors Count',
          value: controller.visitorsToday,
          subtitle: 'Today\'s visitors',
          media: media,
          isLargeScreen: isLargeScreen,
        ),
      ],
    );
  }

  Widget _buildPublicationSale(Size media, bool isLargeScreen) {
    return Column(
      children: [
        _buildStatCard(
          icon: Icons.book_outlined,
          color: Colors.blue,
          title: 'Publications Sold',
          value: '120',
          subtitle: 'Revenue: ₹1,200',
          media: media,
          isLargeScreen: isLargeScreen,
        ),
        SizedBox(height: media.height * 0.015),
        _buildStatCard(
          icon: Icons.star_outline,
          color: Colors.purple,
          title: 'Best Seller',
          value: 'History of Art',
          subtitle: 'Most popular this month',
          media: media,
          isLargeScreen: isLargeScreen,
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color color,
    required String title,
    required String value,
    required String subtitle,
    required Size media,
    required bool isLargeScreen,
  }) {
    return Card(
      elevation: 2,
      shadowColor: color.withValues(alpha: 0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
        },
        borderRadius: BorderRadius.circular(16),
        splashColor: color.withValues(alpha: 0.1),
        highlightColor: color.withValues(alpha: 0.05),
        child: Container(
          padding: EdgeInsets.all(
              isLargeScreen ? media.width * 0.04 : media.width * 0.035),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [Colors.white, color.withValues(alpha: 0.05)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: isLargeScreen ? 32 : 28),
              ),
              SizedBox(width: media.width * 0.04),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: isLargeScreen ? 14 : media.width * 0.035,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: media.height * 0.005),
                    Text(
                      value,
                      style: TextStyle(
                        fontSize: isLargeScreen ? 24 : media.width * 0.055,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: media.height * 0.005),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: isLargeScreen ? 13 : media.width * 0.032,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTicketActions(Size media, bool isLargeScreen) {
    return Padding(
      padding: EdgeInsets.only(top: media.height * 0.025),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: isLargeScreen ? 20 : media.width * 0.05,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: media.height * 0.015),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                HapticFeedback.mediumImpact();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => GroupTicketing(),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(16),
              splashColor: AppColour.archaeologyColor.withValues(alpha: 0.2),
              highlightColor: AppColour.archaeologyColor.withValues(alpha: 0.1),
              child: Ink(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      AppColour.archaeologyColor.withValues(alpha: 0.1),
                      Colors.white,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColour.archaeologyColor.withValues(alpha: 0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Container(
                  padding: EdgeInsets.all(
                      isLargeScreen ? media.width * 0.04 : media.width * 0.035),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColour.archaeologyColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.group_outlined,
                          color: Colors.white,
                          size: isLargeScreen ? 32 : 28,
                        ),
                      ),
                      SizedBox(width: media.width * 0.04),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Collect Ticket',
                              style: TextStyle(
                                fontSize:
                                isLargeScreen ? 18 : media.width * 0.045,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: media.height * 0.005),
                            Text(
                              'Issue tickets for groups',
                              style: TextStyle(
                                fontSize:
                                isLargeScreen ? 14 : media.width * 0.035,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: AppColour.archaeologyColor,
                        size: isLargeScreen ? 24 : 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: media.height * 0.02),
        ],
      ),
    );
  }

  Widget _buildPublicationActions(Size media, bool isLargeScreen) {
    return Padding(
      padding: EdgeInsets.only(top: media.height * 0.025),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: isLargeScreen ? 20 : media.width * 0.05,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: media.height * 0.015),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                HapticFeedback.mediumImpact();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PublicationSalePage(),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(16),
              splashColor: const Color(0xFF17a2b8).withValues(alpha: 0.2),
              highlightColor: const Color(0xFF17a2b8).withValues(alpha: 0.1),
              child: Ink(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF17a2b8).withValues(alpha: 0.1),
                      Colors.white,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF17a2b8).withValues(alpha: 0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Container(
                  padding: EdgeInsets.all(
                      isLargeScreen ? media.width * 0.04 : media.width * 0.035),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF17a2b8),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.library_books_outlined,
                          color: Colors.white,
                          size: isLargeScreen ? 32 : 28,
                        ),
                      ),
                      SizedBox(width: media.width * 0.04),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Collect Publication',
                              style: TextStyle(
                                fontSize:
                                isLargeScreen ? 18 : media.width * 0.045,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: media.height * 0.005),
                            Text(
                              'Generate publication sale bill',
                              style: TextStyle(
                                fontSize:
                                isLargeScreen ? 14 : media.width * 0.035,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: const Color(0xFF17a2b8),
                        size: isLargeScreen ? 24 : 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: media.height * 0.02),
        ],
      ),
    );
  }
}