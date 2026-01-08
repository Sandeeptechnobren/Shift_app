// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
//
// import '../../../../shared_widgets/base/app_screen_scaffold.dart';
//
// class ViewPricingScreen extends StatefulWidget {
//   const ViewPricingScreen({super.key, required this.url});
//   final String url;
//
//   @override
//   State<ViewPricingScreen> createState() => _ViewPricingScreenState();
// }
//
// class _ViewPricingScreenState extends State<ViewPricingScreen> {
//   late WebViewController _controller;
//
//   @override
//   Widget build(BuildContext context) {
//     return AppScreenScaffold(
//       child: WebView(
//         initialUrl: widget.url,
//         javascriptMode: JavascriptMode.unrestricted,
//         onWebViewCreated: (WebViewController webViewController) {
//           _controller = webViewController;
//         },
//       ),
//     );
//   }
// }
