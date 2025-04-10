// ignore_for_file: constant_identifier_names

const String url = "https://alexdelic91.softvencefsd.xyz";

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const APP_KEY = "App-Key";
  static const ACCEPT_LANGUAGE = "Accept-Language";
  static const ACCEPT_LANGUAGE_VALUE = "pt";
  static const APP_KEY_VALUE = String.fromEnvironment("APP_KEY_VALUE");
  static const ACCEPT_TYPE = "application/json";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";
}

final class PaymentGateway {
  PaymentGateway._();
  static String gateway(String orderId) => "";
}

final class Endpoints {
  Endpoints._();
  //backend_url

  //Authentication Section
  static String signUp() => "/api/users/register";
  static String logIn() => "/api/users/login";
  static String verifyEmail() => "/api/users/login/email-verify";
  static String verifyOtp() => "/api/users/login/otp-verify";
  static String otpResend() => "/api/users/login/otp-resend";
  static String resetPassword() => "/api/users/login/reset-password";
  // static String verifyOtpFP() => "/api/verify-otp";
  static String logout() => "/api/users/logout";

  static String getNotification() => "/api/notifications";

  // Settings Section
  static String deleteAccount() => "/api/users/delete";
  static String updateProfile() => "/api/users/data/update";
  static String getProfile() => "/api/users/data";
  static String helpCenter() => "/api/request-for-help";

  static String upcomingjob() => "/api/job-post/upcoming";
  //Privacy Policy and Terms and conditions
  static String termsAndCondition() => "/terms-and-conditions";
  static String privacyPolicy() => "/privacy-policy";
  static String faqs() => "/api/faq";

  //Customer Home
  static String pastBooking() => "/api/booking/get/past";
  static String categories() => "/api/categories";
  static String subCategories(int id) => "/api/sub-categories/$id";
  static String getCategoryWiseProfileFilter(int id) =>
      "/api/providers?category_id=$id";
  static String upcomingBooking() => "/api/booking/get/upcoming";
  // static String pro({required int categoryId}) => "/api/providers?category_id=$categoryId";
  static String providers({
    int? categoryId,
    double? latitude,
    double? longitude,
    int? subcategoryId,
    double? avgRating,
    int? radius,
  }) {
    return "/api/providers?category_id=$categoryId"
        "${longitude == null ? '' : '&longitude=$longitude'}"
        "${latitude == null ? '' : '&latitude=$latitude'}"
        "${subcategoryId == null ? '' : '&sub_category_id=$subcategoryId'}"
        "${radius == null ? '' : '&radius=$radius'}"
        "${avgRating == null ? '' : '&avg_rating=$avgRating'}";
  }

  static String bookmark({required int serviceProviderId}) =>
      "/api/bookmarks/$serviceProviderId";
  static String getBookmark() => "/api/bookmarks";
  static String booking() => "/api/booking/create";
  static String cancelBooking({required int id}) => "/api/booking/cancel/$id";
  static String careselbanners() => "/api/banners";
  static String pastJob() => "/api/job-post/past";
  static String myRating() => "/api/feedback";
  static String jobHistoryDelete() => "/api/past/history-delete";
  static String allReview({required String reviewQuery}) =>
      "/api/reviews?q=$reviewQuery";

  //gloabal url
  static String gDistanceApi() =>
      "https://maps.googleapis.com/maps/api/distancematrix/json?origins=";
  static String successfulPaymentUrlPrefix() => "";
  static String failedPaymentUrlPrefix() => "";
  static String paymentUrlProcessing() => "";

  ///Old Apis
  //   static String resendEmailVarificationOtp() =>
  //       "/api/resend-email-verification-otp";
  //   static String verifyCode() => "/api/verify-email";

  //   static String forgotPasswordEmail() => "/api/forget-password";
  //   static String profile() => "/api/profile/details";

  //   static String getAllRemainders() => "/api/reminder";
  //   static String addNewRemainder() => "/api/reminder";
  //   static String remainder(String slug) => "/api/reminder/$slug";
  //   static String deleteRemainder(int slug) => "/api/reminder/$slug";
  //   static String updateRemainder(int slug) => "/api/reminder/$slug";

  //   static String changeStatus(int slug) => "/api/reminder/status/$slug";
  //   static String categoryByType() => "/api/category-type";
  //   static String quoteListByCategoryWithIdes(ids) =>
  //       "/api/quote?per_page=1000&page=1&categories=$ids";
  //   static String quoteAllList() => "/api/quote?per_page=1000&page=1";
  //   static String favQuote() => "/api/favourite/quote";
  //   static String addQuote() => "/api/personal-quote";
  //   static String deleteFavQuote() => "/api/favourite/quote/remove";
  //   static String theme() => "/api/theme";
  //   static String personalQuote() => "/api/personal-quote";
  // static String deleteMyQuote(int slug) => "/api/personal-quote/$slug";
  // static String appCategories() => "/api/product-categories";
  // static String allShopCategories() => "/api/shop-categories";
  // static String getShopByCategories(String slug) =>
  //     "/api/shop-categories/$slug/";
  // static String allShops(double lat, double lng) =>
  //     "/api/shops?lat=$lat&lng=$lng";
  // static String searchShops() => "/api/filter-shops";

  // static String socialLogin() => "/api/social-login";

  // static String allShopSubCategories() => "/api/shop-sub-categories";
  // static String shopDetails(String slug) => "/api/shops/$slug";
  // static String productDetails(String slug) => "/api/products/$slug";
  // static String shopsProductCategories() => "/api/product-categories";
  // static String shopProducts(String slug) => "/api/shops/$slug/products";
  // static String orders() => "/api/orders";
  // static String allOrders() => "/api/all-orders";
  // static String reOrders() => "/api/re-order";
  // static String ordersOngoing() => "/api/orders-ongoing";
  // static String orderDetail(String orderId) => "/api/orders/$orderId";

  // static String deliveryAddresses() => "/api/v2/delivery-addresses";
  // static String deleteDeliveryAddress(int id) => "/api/delivery-addresses/$id";
  // static String saveDeliveryAddress() => "/api/save-delivery-address";
  // static String updateAddress() => "/api/update-address";
  // static String postIssues() => "/api/register-issue";
  // static String defaultDeliveryAddress() => "/api/default-delivery-address";

  // static String carts() => "/api/carts";
  // static String addToCart() => "/api/carts";

  // static String addMultipleAddon() => "/api/cart-addons-multiple";
  // static String paymentMethods() => "/api/payment-methods";
  // static String timeSlots(String slug) => "/api/shops/$slug/time-slots";

  // static String changePassword() => "/api/change-password";
  // static String sliders() => "/api/sliders";
  // static String sendMailToAdmin() => "/api/send-mail-to-admin";
  // static String adminSettings() => "/api/admin-settings";
  // static String trendingFood() => "/api/trending-food";
  // static String deviceToken() => "/api/device-token";
  // static String deleteToken() => "/api/delete-device-token";
  // static String productRating() => "/api/product-rating";
  // static String applyVoucher() => "/api/apply-voucher";
  // static String reviews() => "/api/reviews";
  // static String removeVoucher() => "/api/remove-voucher";
  // static String getCartRestaurant() => "/api/cart-restaurant";
  // static String getFavouriteRestaurant() => "/api/favourite-restaurants";
  // static String makeFavouriteRestaurant() => "/api/favourite-restaurant";
  // static String getDefaultDeliveryAddress() =>
  //     "/api/get-default-delivery-address";
  // static String getProductByCategory(String slug) =>
  //     "/api/product-categories/$slug/products";
  // static String getSubCategoryByCategory(String slug) =>
  //     "/api/shop-categories/$slug/subs";
  // static String postCancelOrder() => "/api/order-cancel";
  // static String getDeliveryAddressCategory() =>
  //     "/api/delivery-address-categories";
  // static String getCartProcessingTime(num time, num id) =>
  //     "/api/cart-food-processing-time?duration=$time&restaurant_id=$id";
  // static String getFilteredProduct() => "/api/filter-products";
}
