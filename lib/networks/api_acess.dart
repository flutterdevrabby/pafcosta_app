import 'package:rxdart/rxdart.dart';
import '../features/auth/data/rx_post_login/model/post_login_model.dart';
import '../features/auth/data/rx_post_login/rx.dart';
import '../features/edit_profile/data/rx_get_profile/model/profile_model.dart';
import '../features/edit_profile/data/rx_get_profile/rx.dart';
import '../features/edit_profile/data/rx_post_profile/rx.dart';
import '../features/record_evidance/data/model/post_submit_task_model.dart';
import '../features/record_evidance/data/rx_post/rx.dart';
import '../features/social/data/model/get_social_post_model.dart';
import '../features/social/data/model/post_like_model.dart';
import '../features/social/data/rx_get_social_post/rx.dart';
import '../features/social/data/rx_post_like/rx.dart';
import '../features/task/data/rx_get/model/core_task_model.dart';
import '../features/task/data/rx_get/rx.dart';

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
PostLikeRx postLikeRxObj = PostLikeRx(
  empty: PostLikeModel(),
  dataFetcher: BehaviorSubject<PostLikeModel>(),
);
UserProfileRx userProfileRxObj = UserProfileRx(
  empty: ProfileModel(),
  dataFetcher: BehaviorSubject<ProfileModel>(),
);
PostProfileRx postProfileRxObj = PostProfileRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
CoreTaskRx coreTaskRxObj = CoreTaskRx(
  empty: CoreTaskModel(),
  dataFetcher: BehaviorSubject<CoreTaskModel>(),
);
/* CompanyPositionRx companyPositionRxObj = CompanyPositionRx(
  empty: CompanyPositionModel(),
  dataFetcher: BehaviorSubject<CompanyPositionModel>(),
); */
