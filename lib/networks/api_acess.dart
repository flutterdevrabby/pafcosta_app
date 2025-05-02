import 'package:rxdart/rxdart.dart';
import '../features/auth/data/model/post_login_model.dart';
import '../features/auth/data/rx_post_login/rx.dart';

PostLoginRx postLoginRxObj = PostLoginRx(
  empty: PostLoginModel(),
  dataFetcher: BehaviorSubject<PostLoginModel>(),
);
