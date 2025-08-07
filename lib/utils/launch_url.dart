import 'package:url_launcher/url_launcher.dart';
import 'package:fluttertoast/fluttertoast.dart';

void launchArticleUrl(String url) async {
  final uri = Uri.parse(url);
    bool isLaunched = await launchUrl(uri, mode: LaunchMode.externalApplication);
  if (!isLaunched) {
    if (!isLaunched) {
      Fluttertoast.showToast(
        msg: "Could not launch the article.",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
      );
    }
  }
}
