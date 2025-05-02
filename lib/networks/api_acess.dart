import 'package:rxdart/rxdart.dart';
import '../features/auth/data/model/post_login_model.dart';
import '../features/auth/data/rx_post_login/rx.dart';
import '../features/record_evidance/data/model/post_submit_task_model.dart';
import '../features/record_evidance/data/rx_post/rx.dart';
import '../features/social/data/model/get_social_post_model.dart';
import '../features/social/data/rx_get_social_post/rx.dart';

PostLoginRx postLoginRxObj = PostLoginRx(
  empty: PostLoginModel(),
  dataFetcher: BehaviorSubject<PostLoginModel>(),
);
GetSocailPostRx getSocailPostRxObj = GetSocailPostRx(
  empty: GetSocialPostModel(),
  dataFetcher: BehaviorSubject<GetSocialPostModel>(),
);
PostSubmitTaskRx postSubmitTaskModelObj = PostSubmitTaskRx(
  empty: PostSubmitTaskModel(),
  dataFetcher: BehaviorSubject<PostSubmitTaskModel>(),
);
