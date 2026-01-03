import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:directive_sun/constant/app_constant/AppConstant.dart';
import 'package:directive_sun/constant/app_universal/appUniversal.dart';
import 'package:directive_sun/core/theme/app_theme/app_color.dart';
import 'package:directive_sun/presentation/widgets/CustomAppBar/CustomAppBar.dart';
import 'package:directive_sun/presentation/widgets/CustomLoader/CustomLoader.dart';
import 'package:directive_sun/presentation/widgets/CustomScaffold/CustomScaffold.dart';
import 'package:webview_flutter/webview_flutter.dart';

class GeneralWebView extends StatelessWidget {
  const GeneralWebView({super.key, required this.url, required this.title});

  final String url;
  final String title;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppColors appColor = theme.extension<AppColors>()!;

    final WebViewController controller = WebViewController();
    return CustomScaffold(
      extendBodyBehindAppBar: true,
      noPadding: true,
      appBar: CustomAppBar(
        titleText: title,
        iconColor: appColor.appPrimary,
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 90.h),
        child: Stack(
          children: [
            Positioned.fill(
              child: WebViewWidget(
                controller: controller
                  ..setJavaScriptMode(JavaScriptMode.unrestricted)
                  ..setNavigationDelegate(
                    NavigationDelegate(
                      onPageFinished: (String url) async {
                        const script = '''
                  // Remove the header
                  var header = document.querySelector('#masthead');
                  if (header) {
                    header.remove();
                  }

                  // Remove the footer
                  var footer = document.querySelector('div.footcontent');
                  if (footer) {
                    footer.remove();
                  }

                  // Remove the footarea
                  var footArea = document.querySelector('div.footarea');
                  if (footArea) {
                    footArea.remove();
                  }
                  
                  // Remove the contactforex section
                  var contactForex = document.querySelector('#contactforex');
                  if (contactForex) {
                    contactForex.remove();
                  }

                  // Handle any leftover empty spaces by adjusting parent containers
                  [header, footer, footArea, contactForex].forEach((element) => {
                    if (element && element.parentElement) {
                      element.parentElement.style.margin = "0";
                      element.parentElement.style.padding = "0";
                      element.parentElement.style.height = "auto";
                      element.parentElement.style.display = "block";
                    }
                  });
                ''';

                        try {
                          await controller.runJavaScript(
                            script,
                          ); // Use the same controller
                          debugPrint(
                            'Header, footer, and footarea removed successfully',
                          );
                        } catch (e) {
                          debugPrint('Failed to execute JavaScript: $e');
                        }
                        Universal.webViewLoading.value = false;
                      },
                      onPageStarted: (String url) {
                        debugPrint('Page loading started');
                      },
                    ),
                  )
                  ..loadRequest(Uri.parse(url)),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              bottom: 0,
              child: Obx(
                () => Visibility(
                  visible: Universal.webViewLoading.value,
                  child: Container(
                    color: Colors.white,
                    width: MediaQuery.of(context).size.width,
                    height: 1.sh,
                    child: const Center(child: CustomLoader()),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
