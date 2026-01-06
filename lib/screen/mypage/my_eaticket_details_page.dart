// import 'package:eaticket_user_app/experimental/app.dart';
import 'package:eaticket_user_app/model/eaticket.dart';
import 'package:eaticket_user_app/constants/color.dart';
import 'package:eaticket_user_app/widgets/common/custom_app_bar.dart';
import 'package:eaticket_user_app/widgets/common/custom_inner_app_bar.dart';
import 'package:eaticket_user_app/widgets/common/custom_qrcode.dart';
import 'package:eaticket_user_app/provider/eaticket_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EaticketDetailPage extends ConsumerStatefulWidget {
  const EaticketDetailPage({super.key, required this.eaticket});

  final Eaticket eaticket;

  @override
  ConsumerState<EaticketDetailPage> createState() => _EaticketDetailPageState();
}

class _EaticketDetailPageState extends ConsumerState<EaticketDetailPage> {
  late bool isAvailable;

  @override
  void initState() {
    super.initState();
    isAvailable = widget.eaticket.available;
  }

  void _showMore(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.report_problem),
                title: const Text('問題を報告する'),
                onTap: () {
                  Navigator.pop(context);
                  _showProblemTypeSelection(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.shopping_cart),
                title: const Text('返金をリクエスト'),
                onTap: () {
                  Navigator.pop(context);
                  _showRefundConfirmation(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showProblemTypeSelection(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            '問題の種類を選択',
            style: TextStyle(fontSize: 18),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.error_outline),
                title: const Text('食券が既に使用済みと表示される'),
                onTap: () {
                  Navigator.pop(context);
                  _showProblemConfirmation(context, '食券が既に使用済みと表示される');
                },
              ),
              ListTile(
                leading: const Icon(Icons.error_outline),
                title: const Text('食券が存在しないと表示される'),
                onTap: () {
                  Navigator.pop(context);
                  _showProblemConfirmation(context, '食券が存在しないと表示される');
                },
              ),
              ListTile(
                leading: const Icon(Icons.error_outline),
                title: const Text('その他の問題'),
                onTap: () {
                  Navigator.pop(context);
                  _showProblemConfirmation(context, 'その他の問題');
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showProblemConfirmation(BuildContext context, String problemType) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            '問題報告の確認',
            style: TextStyle(fontSize: 18),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('食券: ${widget.eaticket.displayTitle}'),
              const SizedBox(height: 8),
              Text('問題の種類: $problemType'),
              const SizedBox(height: 16),
              const Text('この問題について調査いたします。\nよろしいでしょうか？'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('キャンセル'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _showProblemCompletion(context);
              },
              child: const Text('確認'),
            ),
          ],
        );
      },
    );
  }

  void _showProblemCompletion(BuildContext context) {
    // Invalidate the ticket
    final updatedEaticket = widget.eaticket.copyWith(available: false);
    ref.read(userEaticketProvider.notifier).invalidateTicket(updatedEaticket);
    setState(() {
      isAvailable = false;
    });

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            '問題報告完了',
            style: TextStyle(fontSize: 18),
          ),
          content: const Text('問題の報告を受け付けました。\n調査結果が分かり次第メールでご連絡いたします。'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _showRefundConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            '返金リクエストの確認',
            style: TextStyle(fontSize: 18),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('食券: ${widget.eaticket.displayTitle}'),
              const SizedBox(height: 16),
              const Text('この返金リクエストは取り消すことができません。\n本当に返金をリクエストしますか？'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('キャンセル'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _showRefundCompletion(context);
              },
              child: const Text('確認'),
            ),
          ],
        );
      },
    );
  }

  void _showRefundCompletion(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            '返金リクエスト完了',
            style: TextStyle(fontSize: 18),
          ),
          content: const Text('返金処理は3営業日以内に完了します。\nご利用ありがとうございました。'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: customInnerAppBar(
          context: context, title: widget.eaticket.displayTitle),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 8, bottom: 5),
              child: CustomAppBar(title: '食券を利用'),
            ),
            if (!isAvailable)
              Container(
                width: 850,
                padding: const EdgeInsets.symmetric(vertical: 10),
                margin: const EdgeInsets.only(bottom: 15),
                decoration: BoxDecoration(
                  color: Colors.red.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'この食券は問題が報告され、現在利用できません。',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            else
              Container(
                width: 850,
                height: 430,
                decoration: BoxDecoration(
                    color: kPrimaryContainerColor,
                    border: Border.all(width: 2.6, color: kPrimaryColor),
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(width: 80),
                        Text(
                          widget.eaticket.displayTitle,
                          style: Theme.of(context).textTheme.headlineMedium,
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(
                          width: 80,
                          child: GestureDetector(
                            onTap: () => _showMore(context),
                            child: const Icon(Icons.more_vert),
                          ),
                        )
                      ],
                    ),
                    Text(
                      "発券日：${widget.eaticket.createdAt}",
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    SizedBox(
                      height: 260,
                      width: 260,
                      child: Card(
                        child: Center(
                            child: CustomQRcode(
                          body: widget.eaticket.ticketHash,
                        )),
                      ),
                    ),
                    const Text(
                      'こちらのQRコードをカフェテリアのカウンターでご提示下さい。',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
