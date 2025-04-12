import 'package:pafcosta/provider/sign_in_provider.dart';
import 'package:provider/provider.dart';
import '../provider/login_provider.dart';
import '../provider/media_picker_provider.dart';
import '../provider/reset_password_provider.dart';
import '../provider/social_news_view_provider.dart';

var providers = [
  ChangeNotifierProvider<SignupProvider>(
    create: ((context) => SignupProvider()),
  ),
  ChangeNotifierProvider<LoginProvider>(create: ((context) => LoginProvider())),
  ChangeNotifierProvider<SocialNewsViewProvider>(
    create: ((context) => SocialNewsViewProvider()),
  ),
  ChangeNotifierProvider<MediaPickerProvider>(
    create: ((context) => MediaPickerProvider()),
  ),
  ChangeNotifierProvider<ResetPasswordProvider>(
    create: ((context) => ResetPasswordProvider()),
  ),
  
];
