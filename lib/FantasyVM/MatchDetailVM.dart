import 'package:fantacy11/FantasyModel/MatchDetailModel.dart';
import 'package:fantacy11/FantasyRepo/MatchDetailRepo.dart';
import 'package:flutter/material.dart';

enum MatchDetailState { idle, loading, success, error }

class MatchDetailViewModel extends ChangeNotifier {
  final MatchDetailRepositoryBase _repository;

  MatchDetailViewModel({MatchDetailRepositoryBase? repository})
      : _repository = repository ?? MatchDetailRepository();

  MatchDetailState _state = MatchDetailState.idle;
  MatchDetailModel? _match;
  String _errorMessage = '';

  MatchDetailModel? get match => _match;
  bool get isLoading => _state == MatchDetailState.loading;
  bool get hasError => _state == MatchDetailState.error;
  bool get hasData => _state == MatchDetailState.success;
  String get errorMessage => _errorMessage;

  Future<void> fetchMatchById(int matchId) async {
    _state = MatchDetailState.loading;
    notifyListeners();
    try {
      _match = await _repository.getMatchById(matchId);
      _state = MatchDetailState.success;
    } catch (e) {
      _errorMessage = e.toString();
      _state = MatchDetailState.error;
    }
    notifyListeners();
  }
}