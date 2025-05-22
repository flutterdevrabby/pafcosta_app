import 'package:pafcosta/provider/sign_in_provider.dart';
import 'package:provider/provider.dart';

import '../provider/edit_profile_provider.dart';
import '../provider/login_provider.dart';
import '../provider/record_evidance_media_provider.dart';
import '../provider/reset_password_provider.dart';
import '../provider/social_media_provider.dart';
import '../provider/social_news_view_provider.dart';

var providers = [
  ChangeNotifierProvider<SignupProvider>(
    create: ((context) => SignupProvider()),
  ),
  ChangeNotifierProvider<LoginProvider>(create: ((context) => LoginProvider())),
  ChangeNotifierProvider<SocialNewsViewProvider>(
    create: ((context) => SocialNewsViewProvider()),
  ),
  ChangeNotifierProvider<RecordEvidanceMediaProvider>(
    create: ((context) => RecordEvidanceMediaProvider()),
  ),
  ChangeNotifierProvider<ResetPasswordProvider>(
    create: ((context) => ResetPasswordProvider()),
  ),
  ChangeNotifierProvider<SocialMediaProvider>(
    create: ((context) => SocialMediaProvider()),
  ),
  ChangeNotifierProvider<EditProfileProvider>(
    create: ((context) => EditProfileProvider()),
  ),
];
