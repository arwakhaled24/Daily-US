import 'package:flutter/material.dart';
import '../../data/model/news_model.dart';
import '../../data/repo/headlines_repo.dart';

class HeadlinesViewModel extends ChangeNotifier {
  final HeadlinesRepo headlinesRepo;

  HeadlinesViewModel({required this.headlinesRepo});

  List<Article> _articles = [];
  String? _error;
  bool _isLoading = false;

  List<Article> get articles => _articles;
  String? get error => _error;
  bool get isLoading => _isLoading;

  Future<void> fetchHeadlines() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _articles = await headlinesRepo.getHeadlines();
    } catch (e) {
      _error = 'Failed to load headlines';
    }
    _isLoading = false;
    notifyListeners();
  }


}
