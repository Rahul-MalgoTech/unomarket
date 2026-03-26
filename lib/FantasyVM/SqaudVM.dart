import 'package:fantacy11/FantasyModel/SquadModel.dart';
import 'package:fantacy11/FantasyRepo/SquadRepo.dart';
import 'package:flutter/material.dart';

enum SquadState { idle, loading, success, error }

class SquadViewModel extends ChangeNotifier {
  final SquadRepositoryBase _repo;

  SquadViewModel({SquadRepositoryBase? repo})
      : _repo = repo ?? SquadRepository();

  SquadState _state = SquadState.idle;
  List<SquadTeam> _squads = [];
  String _error = '';

  List<SquadTeam> get squads => _squads;
  bool get isLoading => _state == SquadState.loading;
  bool get hasError => _state == SquadState.error;
  bool get hasData => _state == SquadState.success && _squads.isNotEmpty;
  String get error => _error;

  // All players from both teams combined
  List<SquadPlayer> get allPlayers =>
      _squads.expand((t) => t.players).toList();

  // Players filtered by role
  List<SquadPlayer> byRole(String role) =>
      allPlayers.where((p) => p.playingRole == role).toList();

  List<SquadPlayer> get wicketKeepers => byRole('wk');
  List<SquadPlayer> get batsmen => byRole('bat');
  List<SquadPlayer> get allRounders => byRole('all');
  List<SquadPlayer> get bowlers => byRole('bowl');

  // Team abbr lookup
  String teamAbbr(SquadPlayer player) {
    for (final team in _squads) {
      if (team.players.any((p) => p.pid == player.pid)) {
        return team.abbr;
      }
    }
    return '';
  }

  Future<void> fetchSquads(int matchId) async {
    _state = SquadState.loading;
    notifyListeners();
    try {
      final response = await _repo.getSquads(matchId: matchId);
      _squads = response.squads;
      _state = SquadState.success;
    } catch (e) {
      _error = e.toString();
      _state = SquadState.error;
    }
    notifyListeners();
  }
}