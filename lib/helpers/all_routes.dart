import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:pafcosta/features/auth/presentation/log_in/log_in_screen.dart';
import 'package:pafcosta/features/auth/presentation/sign_up/sign_up_screen.dart';
import 'package:pafcosta/features/home/presentation/home_screen.dart';

import '../features/anual_vote/presentation/anual_voting_screen.dart';
import '../features/auth/presentation/otp/otp_screen.dart';
import '../features/auth/presentation/reset_password/reset_password_screen.dart';
import '../features/bookmark/bookmark_screen.dart';
import '../features/comments/presentation/comment_screen.dart';
import '../features/edit_profile/edit_profile_screen.dart';
import '../features/favorite/presentation/favorite_screen.dart';
import '../features/my_profile/presentation/my_profile_screen.dart';
import '../features/publication_history/presentation/publication_history_screen.dart';
import '../features/record_evidance/presentation/record_evidance_screen.dart';
import '../features/task_history/presentation/task_history_screen.dart';
import '../navigation_screen.dart';

final class Routes {
  static final Routes _routes = Routes._internal();
  Routes._internal();
  static Routes get instance => _routes;

  /// App routes Start

  //static const String authTabScreen = '/authTabScreen';
  static const String recordEvidanceScreen = '/recordEvidanceScreen';
  static const String homeScreen = '/homeScreen';
  static const String logInScreen = '/logInScreen';
  static const String signInScreen = '/signInScreen';
  static const String navigationBarScreen = '/navigationBarScreen';
  static const String myProfileScreen = '/myProfileScreen';
  static const String anualVotingScreen = '/anualVotingScreen';
  static const String taskHistoryScreen = '/taskHistoryScreen';
  static const String notificationScreen = '/notificationScreen';
  static const String commentScreen = '/commentScreen';
  static const String resetPasswordScreen = '/resetPasswordScreen';
  static const String editProfileScreen = '/editProfileScreen';
  static const String bookMarkScreen = '/bookMarkScreen';
  static const String otpScreen = '/otpScreen';
  static const String favoriteScreen = '/favoriteScreen';
  static const String historyScreen = '/historyScreen';
}

final class RouteGenerator {
  static final RouteGenerator _routeGenerator = RouteGenerator._internal();
  RouteGenerator._internal();
  static RouteGenerator get instance => _routeGenerator;

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.historyScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: PublicationHistoryScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => PublicationHistoryScreen(),
            );
      case Routes.favoriteScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: FavoriteScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => FavoriteScreen());
      case Routes.otpScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: OtpScreen(nif: args["nif"]),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => OtpScreen(nif: args["nif"]),
            );
      case Routes.bookMarkScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: BookMarkScreen(id: args['id']),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => BookMarkScreen(id: args['id']),
            );
      case Routes.editProfileScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: EditProfileScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => EditProfileScreen());
      case Routes.resetPasswordScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: ResetPasswordScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => ResetPasswordScreen());
      case Routes.commentScreen:
        final args = settings.arguments as Map<String, dynamic>;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: CommentScreen(id: args['id']),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder: (context) => CommentScreen(id: args['id']),
            );
      /* case Routes.notificationScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: NotificationsScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => NotificationsScreen()); */
      case Routes.taskHistoryScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: TaskHistoryScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => TaskHistoryScreen());
      case Routes.anualVotingScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: AnualVotingScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => AnualVotingScreen());
      case Routes.myProfileScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: MyProfileScreen(),
              settings: settings,
            )
            : CupertinoPageRoute(builder: (context) => MyProfileScreen());
      case Routes.navigationBarScreen:
        final args = settings.arguments as Map<String, dynamic>;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: NavigationScreen(initialIndex: args['index']),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) => NavigationScreen(initialIndex: args['index']),
            );
      case Routes.signInScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: SignupScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => SignupScreen());
      case Routes.logInScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: LogInScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => LogInScreen());
      case Routes.recordEvidanceScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
              widget: RecordEvidanceScreen(
                id: args['id'],
                title: args['title'],
              ),
              settings: settings,
            )
            : CupertinoPageRoute(
              builder:
                  (context) => RecordEvidanceScreen(
                    id: args['id'],
                    title: args['title'],
                  ),
            );
      case Routes.homeScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: HomeScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => HomeScreen());

      default:
        return null;
    }
  }
}

// ignore: unused_element
class _FadedTransitionRoute extends PageRouteBuilder {
  final Widget widget;
  @override
  final RouteSettings settings;

  _FadedTransitionRoute({required this.widget, required this.settings})
    : super(
        settings: settings,
        reverseTransitionDuration: const Duration(milliseconds: 1),
        pageBuilder: (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
        ) {
          return widget;
        },
        transitionDuration: const Duration(milliseconds: 1),
        transitionsBuilder: (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
          Widget child,
        ) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.ease),
            child: child,
          );
        },
      );
}

class ScreenTitle extends StatelessWidget {
  final Widget widget;

  const ScreenTitle({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: .5, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      builder: (context, value, child) {
        return Opacity(opacity: value, child: child);
      },
      child: widget,
    );
  }
}
