import 'package:fantacy11/FantasyModel/UpcomingMatchModel.dart';
import 'package:fantacy11/FantasyRepo/UpcomingMatchRepo.dart';
import 'package:flutter/material.dart';

enum MatchViewState { idle, loading, success, error }

class MatchViewModel extends ChangeNotifier {
  final MatchRepositoryBase _repository;

  MatchViewModel({MatchRepositoryBase? repository})
      : _repository = repository ?? MatchRepository();

  // ── Upcoming ─────────────────────────────────────────────────
  MatchViewState _upcomingState = MatchViewState.idle;
  List<ApiMatchModel> _upcomingMatches = [];

  List<ApiMatchModel> get upcomingMatches => _upcomingMatches;
  bool get isLoading => _upcomingState == MatchViewState.loading;
  bool get hasError => _upcomingState == MatchViewState.error;

  // ── Live ─────────────────────────────────────────────────────
  MatchViewState _liveState = MatchViewState.idle;
  List<ApiMatchModel> _liveMatches = [];

  List<ApiMatchModel> get liveMatches => _liveMatches;
  bool get isLiveLoading => _liveState == MatchViewState.loading;
  bool get hasLiveError => _liveState == MatchViewState.error;

  // ── Completed ────────────────────────────────────────────────
  MatchViewState _completedState = MatchViewState.idle;  // ← was missing
  List<ApiMatchModel> _completedMatches = [];

  List<ApiMatchModel> get completedMatches => _completedMatches;
  bool get isCompletedLoading => _completedState == MatchViewState.loading; // ← fixed
  bool get hasCompletedError => _completedState == MatchViewState.error;    // ← fixed

  // ── Shared ───────────────────────────────────────────────────
  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  // ── Fetch Upcoming ───────────────────────────────────────────
  Future<void> fetchUpcoming({int perPage = 10}) async {
    _upcomingState = MatchViewState.loading;
    notifyListeners();
    try {
      _upcomingMatches = await _repository.getMatches(
        status: 1,
        perPage: perPage,
      );
      _upcomingState = MatchViewState.success;
    } catch (e) {
      _errorMessage = e.toString();
      _upcomingState = MatchViewState.error;
    }
    notifyListeners();
  }

  // ── Fetch Live ───────────────────────────────────────────────
  Future<void> fetchLive({int perPage = 10}) async {
    _liveState = MatchViewState.loading;
    notifyListeners();
    try {
      _liveMatches = await _repository.getMatches(
        status: 3,
        perPage: perPage,
      );
      _liveState = MatchViewState.success;
    } catch (e) {
      _errorMessage = e.toString();
      _liveState = MatchViewState.error;
    }
    notifyListeners();
  }

  // ── Fetch Completed ──────────────────────────────────────────
  Future<void> fetchCompleted({int perPage = 10}) async {
    _completedState = MatchViewState.loading;
    notifyListeners();
    try {
      _completedMatches = await _repository.getMatches(
        status: 2,
        perPage: perPage,
      );
      _completedState = MatchViewState.success;
    } catch (e) {
      _errorMessage = e.toString();
      _completedState = MatchViewState.error;
    }
    notifyListeners();
  }
}