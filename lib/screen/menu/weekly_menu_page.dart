import 'package:eaticket_user_app/app_config.dart';
import 'package:eaticket_user_app/widgets/common/custom_scrollable_center_text.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class WeeklyMenuPage extends StatefulWidget {
  const WeeklyMenuPage({super.key});

  @override
  State<WeeklyMenuPage> createState() => _WeeklyMenuPageState();
}

class _WeeklyMenuPageState extends State<WeeklyMenuPage> {
  late Widget mainContent;
  void _loadContent() {
    try {
      mainContent = SfPdfViewer.network(
        "${AppConfig.serverAddress}/kitchen/menu/latest/",
        canShowScrollHead: true,
        canShowPageLoadingIndicator: true,
        canShowScrollStatus: true,
        enableDoubleTapZooming: true,
      );
    } catch (error) {
      mainContent = const ScrollableCenterCustomText(
        title: 'メニューの読み込み時にエラーが発生しました。',
      );
    }
  }

  // Future<void> _handleRefresh() async {
  //   setState(() {
  //     // Recreate the PDF viewer completely to avoid stuck error handling
  //     mainContent = SfPdfViewer.network(
  //       "${AppConfig.serverAddress}/kitchen/menu/latest/?timestamp=${DateTime.now().millisecondsSinceEpoch}",
  //       canShowScrollHead: true,
  //       canShowPageLoadingIndicator: true,
  //       canShowScrollStatus: true,
  //       enableDoubleTapZooming: true,
  //     );
  //   });
  //   log("handling refresh with recreated PDF viewer");
  //   return Future.value();
  // }

  @override
  void initState() {
    super.initState();
    _loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        // floatingActionButton: FloatingActionButton(
        //   onPressed: _handleRefresh,
        //   child: const Icon(Icons.refresh),
        // ),
        body: SafeArea(child: mainContent));
  }
}
