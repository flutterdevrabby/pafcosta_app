import 'package:pafcosta/features/Evolution/data/rx_get/model/evolution_model_1y.dart';
import 'package:pafcosta/features/auth/data/rx_post_signup/model/post_signup_model.dart';
import 'package:rxdart/rxdart.dart';

import '../features/Evolution/data/rx_get/model/evolution_model_1d.dart';
import '../features/Evolution/data/rx_get/model/evolution_model_3w.dart';
import '../features/Evolution/data/rx_get/model/evolution_model_7d.dart';
import '../features/Evolution/data/rx_get/rx_get_1d/rx.dart';
import '../features/Evolution/data/rx_get/rx_get_1y/rx.dart';
import '../features/Evolution/data/rx_get/rx_get_3w/rx.dart';
import '../features/Evolution/data/rx_get/rx_get_7d/rx.dart';
import '../features/anual_vote/data/rx_get_vote/models/vote_model.dart';
import '../features/anual_vote/data/rx_get_vote/rx.dart';
import '../features/anual_vote/data/rx_post_vote/rx.dart';
import '../features/auth/data/rx_get_job_position/model/job_poistion_model.dart';
import '../features/auth/data/rx_get_job_position/rx.dart';
import '../features/auth/data/rx_password_reset/rx.dart';
import '../features/auth/data/rx_post_login/model/post_login_model.dart';
import '../features/auth/data/rx_post_login/rx.dart';
import '../features/auth/data/rx_post_logout/model/logout_model.dart';
import '../features/auth/data/rx_post_logout/rx.dart';
import '../features/auth/data/rx_post_otp_verify/rx.dart';
import '../features/auth/data/rx_post_signup/rx.dart';
import '../features/bookmark/data/models/bookmark_model.dart';
import '../features/bookmark/data/rx_get_bookmark/rx.dart';
import '../features/comments/data/rx_post_comments/rx.dart';
import '../features/edit_profile/data/rx_get_profile/model/profile_model.dart';
import '../features/edit_profile/data/rx_get_profile/rx.dart';
import '../features/edit_profile/data/rx_post_profile/rx.dart';
import '../features/favorite/data/models/favorite_model.dart';
import '../features/favorite/data/rx_get_favorite/rx.dart';
import '../features/home/data/rx_get/model/home_model.dart';
import '../features/home/data/rx_get/rx.dart';
import '../features/ranking/data/models/ranking_model.dart';
import '../features/ranking/data/rx_get/rx.dart';
import '../features/record_evidance/data/model/post_submit_task_model.dart';
import '../features/record_evidance/data/rx_post/rx.dart';
import '../features/social/data/model/get_comments_model.dart';
import '../features/social/data/model/get_social_post_model.dart';
import '../features/social/data/model/post_bookmark_model.dart';
import '../features/social/data/rx_get_comments/rx.dart';
import '../features/social/data/rx_get_social_post/rx.dart';
import '../features/social/data/rx_post_favorite/rx.dart';
import '../features/social/data/rx_post_like/rx.dart';
import '../features/social/data/rx_post_submit/rx.dart';
import '../features/task/data/rx_get_task/model/core_task_model.dart';
import '../features/task/data/rx_get_task/rx.dart';
import '../features/task/data/rx_get_task_filter/model/task_filtering_model.dart';
import '../features/task/data/rx_get_task_filter/rx.dart';
import '../features/task_history/data/models/task_history_model.dart';
import '../features/task_history/data/rx_get/rx.dart';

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
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
UserProfileRx userProfileRxObj = UserProfileRx(
  empty: ProfileModel(),
  dataFetcher: BehaviorSubject<ProfileModel>(),
);
PostProfileRx postProfileRxObj = PostProfileRx(
  empty: ProfileModel(),
  dataFetcher: BehaviorSubject<ProfileModel>(),
);
CoreTaskRx coreTaskRxObj = CoreTaskRx(
  empty: CoreTaskModel(),
  dataFetcher: BehaviorSubject<CoreTaskModel>(),
);
HomeRx homeRxObj = HomeRx(
  empty: HomeModel(),
  dataFetcher: BehaviorSubject<HomeModel>(),
);
HistoryTaskRx historyTaskRxObj = HistoryTaskRx(
  empty: TaskHistoryModel(),
  dataFetcher: BehaviorSubject<TaskHistoryModel>(),
);

// 1D
Evoluation1DRx evoluation1dRxObj = Evoluation1DRx(
  empty: EvoluationModel1D(),
  dataFetcher: BehaviorSubject<EvoluationModel1D>(),
);

// 7D
Evoluation7DRx evoluation7dRxObj = Evoluation7DRx(
  empty: EvoluationModel7D(),
  dataFetcher: BehaviorSubject<EvoluationModel7D>(),
);
// 3W
Evoluation3WRx evoluation3WRxObj = Evoluation3WRx(
  empty: EvoluationModel3W(),
  dataFetcher: BehaviorSubject<EvoluationModel3W>(),
);

// 1Y
Evoluation1YRx evoluation1YRxObj = Evoluation1YRx(
  empty: EvoluationModel1Y(),
  dataFetcher: BehaviorSubject<EvoluationModel1Y>(),
);

RankingLevelRx rankingLevelRxObj = RankingLevelRx(
  empty: RankingLevelModel(),
  dataFetcher: BehaviorSubject<RankingLevelModel>(),
);
GetCommentsRx getCommentsRxObj = GetCommentsRx(
  empty: CommentsModel(),
  dataFetcher: BehaviorSubject<CommentsModel>(),
);
PostFavoriteRx postFavoriteRxObj = PostFavoriteRx(
  empty: PostFavoriteModel(),
  dataFetcher: BehaviorSubject<PostFavoriteModel>(),
);
GetBookmarkRx getBookmarkRxObj = GetBookmarkRx(
  empty: GetBookmarkModel(),
  dataFetcher: BehaviorSubject<GetBookmarkModel>(),
);
PostCommentRx postCommentRxObj = PostCommentRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
SubmitPostRx submitPostRxObj = SubmitPostRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
GetFavoriteRx getFavoriteRxObj = GetFavoriteRx(
  empty: FavoriteModel(),
  dataFetcher: BehaviorSubject<FavoriteModel>(),
);
TaskFilteringRx taskFilteringRxObj = TaskFilteringRx(
  empty: TaskFilteringModel(),
  dataFetcher: BehaviorSubject<TaskFilteringModel>(),
);
LogoutRx logoutRxObj = LogoutRx(
  empty: LogoutModel(),
  dataFetcher: BehaviorSubject<LogoutModel>(),
);
PasswordResetRx passwordResetRxObj = PasswordResetRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
GetVoteRx getVoteRxObj = GetVoteRx(
  empty: VoteModel(),
  dataFetcher: BehaviorSubject<VoteModel>(),
);
PostVoteRx postVoteRxObj = PostVoteRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
);
 PostSignupRx postSignupRxObj = PostSignupRx(
  empty: SignupModel(),
  dataFetcher: BehaviorSubject<SignupModel>(),
); 
 JobPositionRx jobPositionRxObj = JobPositionRx(
  empty: JobPostionModel(),
  dataFetcher: BehaviorSubject<JobPostionModel>(),
); 
 OtpVerifyRx otpVerifyRxObj = OtpVerifyRx(
  empty: {},
  dataFetcher: BehaviorSubject<Map>(),
); 
