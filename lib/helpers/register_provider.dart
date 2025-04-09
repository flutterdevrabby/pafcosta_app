import 'package:pafcosta/provider/sign_in_provider.dart';
import 'package:provider/provider.dart';
import '../provider/login_provider.dart';
import '../provider/period_selection_provider.dart';
import '../provider/social_news_tab_provider.dart';
import '../provider/social_news_view_provider.dart';

var providers = [
   ChangeNotifierProvider<SignupProvider>(create: ((context) => SignupProvider())), 
   ChangeNotifierProvider<LoginProvider>(create: ((context) => LoginProvider())), 
   ChangeNotifierProvider<PeriodSelectionProvider>(create: ((context) => PeriodSelectionProvider())), 
   ChangeNotifierProvider<SocialNewsTabProvider>(create: ((context) => SocialNewsTabProvider())), 
   ChangeNotifierProvider<SocialNewsViewProvider>(create: ((context) => SocialNewsViewProvider())), 

  
];
