import 'package:fantacy11/FantasyModel/LeaderboardModel.dart';
import 'package:flutter/material.dart';

import '../FantasyRepo/LeaderBoardRepo.dart';

enum LeaderboardState { idle, loading, success, error }

class LeaderboardViewModel extends ChangeNotifier {
  final LeaderboardRepository _repo;

  LeaderboardViewModel({LeaderboardRepository? repo})
      : _repo = repo ?? LeaderboardRepository();

  LeaderboardState _state = LeaderboardState.idle;
  List<LeaderboardEntry> _entries = [];
  int _count = 0;
  String _errorMessage = '';

  List<LeaderboardEntry> get entries => _entries;
  int get count => _count;
  bool get isLoading => _state == LeaderboardState.loading;
  bool get hasError => _state == LeaderboardState.error;
  bool get hasData => _state == LeaderboardState.success;
  String get errorMessage => _errorMessage;

  Future<void> fetchLeaderboard(int matchId) async {
    print('dfsdf');
    _state = LeaderboardState.loading;
    notifyListeners();
    try {
      final response = await _repo.getLeaderboard(matchId);
      _entries = response.data;
      _count = response.count;
      _state = LeaderboardState.success;
    } catch (e) {
      _errorMessage = e.toString();
      _state = LeaderboardState.error;
    }
    notifyListeners();
  }
}