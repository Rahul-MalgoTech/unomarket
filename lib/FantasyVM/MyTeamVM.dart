import 'package:fantacy11/FantasyModel/MyTeamModel.dart';
import 'package:fantacy11/FantasyRepo/MyTeamRepo.dart';
import 'package:flutter/material.dart';

enum MyTeamState { idle, loading, success, error }

class MyTeamViewModel extends ChangeNotifier {
  final MyTeamRepositoryBase _repository;

  MyTeamViewModel({MyTeamRepositoryBase? repository})
      : _repository = repository ?? MyTeamRepository();

  MyTeamState _state = MyTeamState.idle;
  List<MyTeamModel> _teams = [];
  String _errorMessage = '';

  List<MyTeamModel> get teams => _teams;
  bool get isLoading => _state == MyTeamState.loading;
  bool get hasError => _state == MyTeamState.error;
  bool get hasData => _state == MyTeamState.success;
  String get errorMessage => _errorMessage;

  Future<void> fetchMyTeams(int matchId) async {
    _state = MyTeamState.loading;
    notifyListeners();
    try {
      final response = await _repository.getMyTeams(matchId);
      _teams = response.teams;
      _state = MyTeamState.success;
    } catch (e) {
      _errorMessage = e.toString();
      _state = MyTeamState.error;
    }
    notifyListeners();
  }
}