import 'package:fantacy11/FantasyModel/MyContestModel.dart';
import 'package:fantacy11/FantasyRepo/MyContestRepo.dart';
import 'package:flutter/material.dart';

enum MyContestState { idle, loading, success, error }

class MyContestViewModel extends ChangeNotifier {
  final MyContestRepositoryBase _repository;

  MyContestViewModel({MyContestRepositoryBase? repository})
      : _repository = repository ?? MyContestRepository();

  MyContestState _state = MyContestState.idle;
  List<MyContestModel> _contests = [];
  String _errorMessage = '';

  List<MyContestModel> get contests => _contests;
  bool get isLoading => _state == MyContestState.loading;
  bool get hasError => _state == MyContestState.error;
  bool get hasData => _state == MyContestState.success;
  String get errorMessage => _errorMessage;
  int get count => _contests.length;

  Future<void> fetchMyContests(int matchId) async {
    _state = MyContestState.loading;
    notifyListeners();
    try {
      final response =
      await _repository.getJoinedContests(matchId);
      _contests = response.contests;
      _state = MyContestState.success;
    } catch (e) {
      _errorMessage = e.toString();
      _state = MyContestState.error;
    }
    notifyListeners();
  }

  void refresh(int matchId) => fetchMyContests(matchId);
}