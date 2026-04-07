import 'package:flutter/material.dart';
import '../../constants.dart';
import 'engineer_attendance_tab.dart';
import 'engineer_announcements_tab.dart';
import 'engineer_material_requests_tab.dart'; // [ADDED]

class EngineerSiteDetailScreen extends StatelessWidget {
  final String siteId;
  final String siteName;

  const EngineerSiteDetailScreen({
    super.key,
    required this.siteId,
    required this.siteName,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // [CHANGED] 2 to 3
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, size: 20),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppColors.onPrimary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.location_city, color: AppColors.onPrimary, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  siteName,
                  style: AppTextStyles.appBarTitle,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          bottom: TabBar(
            labelColor: AppColors.onPrimary,
            unselectedLabelColor: AppColors.onPrimary.withValues(alpha: 0.7),
            indicatorColor: AppColors.onPrimary,
            indicatorWeight: 3,
            labelStyle: AppTextStyles.label.copyWith(color: AppColors.onPrimary),
            unselectedLabelStyle: AppTextStyles.caption.copyWith(
              color: AppColors.onPrimary.withValues(alpha: 0.7),
            ),
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: const [
              Tab(icon: Icon(Icons.how_to_reg_outlined, size: 20), text: 'Attendance'),
              Tab(icon: Icon(Icons.campaign_outlined, size: 20), text: 'Announcements'),
              Tab(icon: Icon(Icons.image_outlined, size: 20), text: 'Material Requests'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            EngineerAttendanceTab(siteId: siteId),
            EngineerAnnouncementsTab(siteId: siteId),
            EngineerMaterialRequestsTab(siteId: siteId), // [ADDED]
          ],
        ),
      ),
    );
  }
}
