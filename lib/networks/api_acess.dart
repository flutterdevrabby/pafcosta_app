/* import 'package:alexdelic_customer_app/features/all_reviews/data/model/review_model.dart';
import 'package:alexdelic_customer_app/features/all_reviews/data/model/rx.dart';
import 'package:alexdelic_customer_app/features/home/data/rx_get_caresel/model/caresel_model.dart';
import 'package:alexdelic_customer_app/features/home/data/rx_get_category/model/categories_model.dart';
import 'package:alexdelic_customer_app/features/my_bookings/model/past_booking_model.dart';
import 'package:rxdart/rxdart.dart';
import '../features/Auth/data/rx_get_privacy_policy/models/privacy_policy_model.dart';
import '../features/Auth/data/rx_get_privacy_policy/rx.dart';
import '../features/Auth/data/rx_get_terms_and_conditions/models/terms_and_conditions_model.dart';
import '../features/Auth/data/rx_get_terms_and_conditions/rx.dart';
import '../features/Auth/data/rx_post_login/rx.dart';
import '../features/Auth/data/rx_post_otp_resend/rx.dart';
import '../features/Auth/data/rx_post_password_reset/rx.dart';
import '../features/Auth/data/rx_post_sign_up/rx.dart';
import '../features/Auth/data/rx_post_verify_email/rx.dart';
import '../features/Auth/data/rx_post_verify_otp/rx.dart';
import '../features/FAQ/model/faq_model.dart';
import '../features/FAQ/data/rx.dart';
import '../features/book_a_service/data/rx.dart';
import '../features/edit_profile/rx_get_profile/model/fetch_profile_model.dart';
import '../features/edit_profile/rx_get_profile/rx.dart';
import '../features/edit_profile/rx_post_profile_update/model/update_profile_model.dart';
import '../features/edit_profile/rx_post_profile_update/rx.dart';
import '../features/filter_search_result/data/providers/rx.dart';
import '../features/filter_search_result/data/sub_category/rx.dart';
import '../features/filter_search_result/model/sub_category_model.dart';
import '../features/filter_search_result/model/provider_model.dart';
import '../features/help Center/data/rx.dart';
import '../features/home/data/rx_get_caresel/rx.dart';
import '../features/home/data/rx_post_bookmark/rx.dart';
import '../features/home/data/rx_get_category/rx.dart';
import '../features/my_account/data/rx.dart';
import '../features/my_bookings/data/rx_get_upcoming_booking/rx.dart';
import '../features/my_bookings/data/rx_post_cancel_booking/rx.dart';
import '../features/my_bookings/model/upcoming_booking_model.dart';
import '../features/my_favorites/data/model/bookmark_model.dart';
import '../features/my_favorites/data/rx.dart';
import '../features/my_job_post/data/rx_get_past_job/rx.dart';
import '../features/my_job_post/data/rx_get_upcoming_job/rx.dart';
import '../features/my_job_post/model/past_job_model.dart';
import '../features/my_job_post/model/upcoming_job_model.dart';
import '../features/my_ratings/data/rx_get_delete/rx.dart';
import '../features/my_ratings/data/rx_get_rating/model/rating_model.dart';
import '../features/my_ratings/data/rx_get_rating/rx.dart';
import '../features/notifications/data/rx_get_notification/rx.dart';
import '../features/settings/data/rx_post_logout/rx.dart';
import '../features/my_bookings/data/rx_get_past_booking/rx.dart';

//
//
//
//Past Bookings
GetPastBookingRx getPastBookingObj = GetPastBookingRx(
    empty: PastBookingModel(),
    dataFetcher: BehaviorSubject<PastBookingModel>());

//Upcomming Instance
GetUpcommingBookingRx getUpcomingBookingObj = GetUpcommingBookingRx(
    empty: UpcomingBookingModel(),
    dataFetcher: BehaviorSubject<UpcomingBookingModel>());

//Authentication Object

//SignUp Instance
PostSignUpRX postSignupRxObj =
    PostSignUpRX(empty: {}, dataFetcher: BehaviorSubject<Map>());

//Instance of Login
PostLoginRx postLogInRxObj =
    PostLoginRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

// Instance of Terms and Conditions
TermsConditionRx fetchTermsConditionRxObj = TermsConditionRx(
  empty: TermsAndConditionsModel(),
  dataFetcher: BehaviorSubject<TermsAndConditionsModel>(),
);

// Instance of Privacy Policy
PrivacyPolicyRx fetchPrivacyPolicyRxRxObj = PrivacyPolicyRx(
  empty: PrivacyPolicyModel(),
  dataFetcher: BehaviorSubject<PrivacyPolicyModel>(),
);

//Email Verification
PostVerifyEmailRx postVerifyEmailObj =
    PostVerifyEmailRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

//Verify Otp
PostVerifyOtpRx postVerifyOtpObj =
    PostVerifyOtpRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

//Otp Resend
PostOtpResendRx postOtpResendObj =
    PostOtpResendRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

//Password Reset
PasswordResetRx passwordResetObj =
    PasswordResetRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

// Instance of Delete Policy
DeleteAccountRx deleteAccountRx =
    DeleteAccountRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

// Instance of Logout
LogoutRx logoutRxObj = LogoutRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

//Home Categories Instance
GetCategoriesRx getCategoriesObj = GetCategoriesRx(
    empty: CategoryModel(), dataFetcher: BehaviorSubject<CategoryModel>());

///Search Filter Sub Categories
SubCategoryRx getSubCategoriesObj = SubCategoryRx(
    empty: SubCategoryModel(),
    dataFetcher: BehaviorSubject<SubCategoryModel>());

// <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<< Profile Section >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

//Get Profile Instance
GetProfileRx getProfileRxObj = GetProfileRx(
    empty: GetProfileModel(), dataFetcher: BehaviorSubject<GetProfileModel>());

//Help Center Instance
PostHelpCenterRx postHelpCenterRxObj =
    PostHelpCenterRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

//Help Center Instance
GetFAQsRx getFAQsRxObj =
    GetFAQsRx(empty: [], dataFetcher: BehaviorSubject<List<FaqModel>>());

// Search Filter profile Center Instance
GetProvidersRx getProvidersRxObj = GetProvidersRx(
    empty: ProviderModel(), dataFetcher: BehaviorSubject<ProviderModel>());

//Bookmarks  Post Instance
PostBookmarkRx postBookmarkRxObj =
    PostBookmarkRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

//Bookmarks Get Instance
GetBookmarkRx getBookmarkRxObj = GetBookmarkRx(
    empty: BookmarkModel(), dataFetcher: BehaviorSubject<BookmarkModel>());

//Bookings Post Instance
PostBookingServiceRx postBookingServiceRxObj = PostBookingServiceRx(
    empty: {}, dataFetcher: BehaviorSubject<Map<String, dynamic>>());

//Update Profile
PostProfileRx postProfileRxObj = PostProfileRx(
    empty: UpdateProfileModel(),
    dataFetcher: BehaviorSubject<UpdateProfileModel>());

//Bookings Cancel Instance
PostCancelBookingRx postCancelBookingRxObj =
    PostCancelBookingRx(empty: {}, dataFetcher: BehaviorSubject<Map>());

//Caresel Slider Instance
GetCareselRx getCareselRxObj = GetCareselRx(
    empty: CareselModel(), dataFetcher: BehaviorSubject<CareselModel>());

GetAllNotificationRx getAllNotificationRx =
    GetAllNotificationRx(empty: {}, dataFetcher: BehaviorSubject<Map>());
GetUpComingJobRx getUpComingJobRxObj = GetUpComingJobRx(
    empty: UpcommingJobModel(),
    dataFetcher: BehaviorSubject<UpcommingJobModel>());
GetPastJobRx getPastRxObj = GetPastJobRx(
    empty: PastJobModel(), dataFetcher: BehaviorSubject<PastJobModel>());

GetRatingRx getRatingRxObj = GetRatingRx(
    empty: RatingModel(), dataFetcher: BehaviorSubject<RatingModel>());
GetDeleteRx getDeleteRxObj =
    GetDeleteRx(empty: {}, dataFetcher: BehaviorSubject<Map>());
GetReviewRx getReviewRxObj = GetReviewRx(
    empty: ReviewModel(), dataFetcher: BehaviorSubject<ReviewModel>());
 */
