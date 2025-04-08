import 'package:pafcosta/provider/sign_in_provider.dart';
import 'package:provider/provider.dart';
import '../provider/login_provider.dart';
import '../provider/period_selection_provider.dart';

var providers = [
   ChangeNotifierProvider<SignupProvider>(create: ((context) => SignupProvider())), 
   ChangeNotifierProvider<LoginProvider>(create: ((context) => LoginProvider())), 
   ChangeNotifierProvider<PeriodSelectionProvider>(create: ((context) => PeriodSelectionProvider())), 

  
];
