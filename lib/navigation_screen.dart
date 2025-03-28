/* import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
/*  */

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  int _currentIndex = 0;

  void toggleUpdate(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final rollSelection = Provider.of<RollSelectionProvider>(context);

    final isCustomer =
        rollSelection.selectedRole == rollSelection.userRoleCustomer;

    // Define screens based on user role
    final List<Widget> screens =
        isCustomer
            ? [
              const HomeScreen(),
              const EmployeeSettingsScreen(),
              const MessageScreen(),
              const EmployeeProfileScreen(),
            ]
            : [
              const CompanyHomeScreen(),
              const CompanySettingsScreen(),
              const MessageScreen(),
              const CompanyProfileScreen(),
            ];

    return Scaffold(
      body: screens[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: AppColors.c242760,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: toggleUpdate,
        currentIndex: _currentIndex,
        items:
            isCustomer
                ? [
                  BottomNavigationBarItem(
                    label: '',
                    icon: svgPictureAsset(Assets.icons.home, 0),
                  ),
                  BottomNavigationBarItem(
                    label: '',
                    icon: svgPictureAsset(Assets.icons.settings, 1),
                  ),
                  BottomNavigationBarItem(
                    label: '',
                    icon: svgPictureAsset(Assets.icons.message, 2),
                  ),
                  BottomNavigationBarItem(
                    label: '',
                    icon: svgPictureAsset(Assets.icons.profile, 3),
                  ),
                ]
                : [
                  BottomNavigationBarItem(
                    label: '',
                    icon: svgPictureAsset(Assets.icons.home, 0),
                  ),
                  BottomNavigationBarItem(
                    label: '',
                    icon: svgPictureAsset(Assets.icons.settings, 1),
                  ),
                  BottomNavigationBarItem(
                    label: '',
                    icon: svgPictureAsset(Assets.icons.message, 2),
                  ),
                  BottomNavigationBarItem(
                    label: '',
                    icon: svgPictureAsset(Assets.icons.profile, 3),
                  ),
                ],
      ),
    );
  }

  Widget svgPictureAsset(icon, index) {
    return SvgPicture.asset(
      icon,
      width: 20.w,
      height: 20.h,
      colorFilter: ColorFilter.mode(
        _currentIndex == index ? AppColors.c242760 : Colors.grey,
        BlendMode.srcIn,
      ),
    );
  }
}
 */