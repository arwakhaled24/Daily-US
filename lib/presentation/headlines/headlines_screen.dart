import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import '../../utils/launch_url.dart';
import '../widget/article_card_wiget.dart';
import 'headlines_viewmodel.dart';
import 'package:fluttertoast/fluttertoast.dart';


class HeadlinesScreen extends StatelessWidget {
  const HeadlinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HeadlinesViewModel>();

    if (vm.error != null) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        Fluttertoast.showToast(
          msg: vm.error!,
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.black87,
          textColor: Colors.white,
        );
      });
    }

    return Scaffold(
      appBar: AppBar(title: Center(child: const Text('Daily US', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w500)))),
      body: Builder(builder: (_) {
        if (vm.isLoading) {
          return const Center(child: CircularProgressIndicator(color: Colors.black,));
        } else if (vm.articles.isEmpty) {
          return const Center(child: Text('No headlines found'));
        }

        return ListView.builder(
          itemCount: vm.articles.length,
          itemBuilder: (_, index) {
            final article = vm.articles[index];
            return NewsCard(
              article: article,
              onTap: () => launchArticleUrl(article.url)
            );
          },
        );
      }),
    );
  }
}
