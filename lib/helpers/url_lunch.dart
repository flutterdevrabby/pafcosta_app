import 'package:pafcosta/helpers/toast.dart';
import 'package:url_launcher/url_launcher.dart';

/// Launches the given URL in an in-app browser view (for Android and iOS).
/// Shows a user-friendly error if the launch fails.
Future<void> urlLaunch(String url) async {
  try {
    final Uri uri = Uri.parse(url);

    // Use in-app browser mode for Android and iOS 
    final launchMode = LaunchMode.inAppBrowserView;

    final launched = await launchUrl(uri, mode: launchMode);

    if (!launched) {
      ToastUtil.showShortToast(
        title: "Failed to launch the link.",
        message: "",
      );
    }
  } catch (e) {
    ToastUtil.showShortToast(
      title: "Something went wrong: ${e.toString()}",
      message: "",
    );
  }
}
