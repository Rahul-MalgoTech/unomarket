import 'package:flutter/material.dart';

class MatchInfo {
  final String team1;
  final String team2;
  final String team1Name;
  final String team2Name;
  final String leagueName;
  final String matchTime;
  final String leftText;
  final String rightText;
  final String team1Logo;
  final String team2Logo;
  final Color team1Color;
  final Color team2Color;

  MatchInfo(
    this.team1,
    this.team2,
    this.team1Name,
    this.team2Name,
    this.leagueName,
    this.matchTime,
    this.leftText,
    this.rightText,
    this.team1Logo,
    this.team2Logo,
    this.team1Color,
    this.team2Color,
  );

  static final List<MatchInfo> matches = [
    MatchInfo(
      'BLAZER BULLS',
      'POWER PANDAS',
      'BLB',
      'PPD',
      'Premier League',
      'LIVE',
      '2 Team   3 Contests',
      ' ',
      'assets/TeamLogo/Vector Smart Object-2.png',
      'assets/TeamLogo/Layer 3093.png',
      Colors.red,
      Colors.green,
    ),
    MatchInfo(
      'WOLVES UNITED',
      'COBRA GUARDIANS',
      'WLS',
      'CBR',
      'Premier League',
      '0h 9m',
      'Max \$10 Million',
      'Lineup Announced',
      'assets/TeamLogo/Vector Smart Object-6.png',
      'assets/TeamLogo/Vector Smart Object-5.png',
      Colors.blue,
      Colors.deepPurple,
    ),
    MatchInfo(
        'MEXICAN TIGERS',
        'SHARK CHAMPIONS',
        'MXT',
        'SKC',
        'Mexican League',
        '3h 29m',
        'Max \$5 Million',
        ' ',
        'assets/TeamLogo/Vector Smart Object-4.png',
        'assets/TeamLogo/Vector Smart Object-3.png',
        const Color(0xff875E12),
        Colors.blue),
    MatchInfo(
        'BLAZER BULLS',
        'POWER PANDAS',
        'BLB',
        'PPD',
        'Premier League',
        'LIVE',
        '2 Team   3 Contests',
        ' ',
        'assets/TeamLogo/Vector Smart Object-2.png',
        'assets/TeamLogo/Layer 3093.png',
        Colors.red,
        Colors.blue),
    MatchInfo(
      'WOLVES UNITED',
      'GREAT GORILLAS',
      'WLS',
      'GGS',
      'Mexican League',
      '3h 29m',
      '2 Team   3 Contests',
      ' ',
      'assets/TeamLogo/Vector Smart Object-1.png',
      'assets/TeamLogo/Vector Smart Object.png',
      const Color(0xff847313),
      Colors.purpleAccent,
    ),
  ];
}
