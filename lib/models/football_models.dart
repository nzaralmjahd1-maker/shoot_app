class MatchModel {
  const MatchModel({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeGoals,
    required this.awayGoals,
    required this.status,
    this.minute,
    this.homeLogo,
    this.awayLogo,
    this.kickoffUtc,
  });

  final int id;
  final String homeTeam;
  final String awayTeam;
  final int homeGoals;
  final int awayGoals;
  final String status;
  final int? minute;
  final String? homeLogo;
  final String? awayLogo;
  final DateTime? kickoffUtc;

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return MatchModel(
      id: _asInt(json['id'] ?? json['fixture_id']),
      homeTeam: (json['homeTeam'] ?? json['home_team'] ?? 'الفريق المضيف').toString(),
      awayTeam: (json['awayTeam'] ?? json['away_team'] ?? 'الفريق الضيف').toString(),
      homeGoals: _asInt(json['homeGoals'] ?? json['home_goals']),
      awayGoals: _asInt(json['awayGoals'] ?? json['away_goals']),
      status: (json['status'] ?? 'NS').toString(),
      minute: json['minute'] == null ? null : _asInt(json['minute']),
      homeLogo: (json['homeLogo'] ?? json['home_logo'])?.toString(),
      awayLogo: (json['awayLogo'] ?? json['away_logo'])?.toString(),
      kickoffUtc: DateTime.tryParse(
        (json['kickoffUtc'] ?? json['kickoff_utc'] ?? '').toString(),
      ),
    );
  }

  static int _asInt(dynamic value) =>
      value is int ? value : int.tryParse(value?.toString() ?? '') ?? 0;
}

class StandingModel {
  const StandingModel({
    required this.teamName,
    required this.played,
    required this.won,
    required this.drawn,
    required this.lost,
    required this.points,
    this.position = 0,
    this.logo,
  });

  final String teamName;
  final int played;
  final int won;
  final int drawn;
  final int lost;
  final int points;
  final int position;
  final String? logo;

  factory StandingModel.fromJson(Map<String, dynamic> json) {
    int number(dynamic value) =>
        value is int ? value : int.tryParse(value?.toString() ?? '') ?? 0;

    return StandingModel(
      teamName: (json['teamName'] ?? json['team_name'] ?? 'فريق').toString(),
      played: number(json['played']),
      won: number(json['won']),
      drawn: number(json['drawn']),
      lost: number(json['lost']),
      points: number(json['points']),
      position: number(json['position']),
      logo: (json['logo'] ?? json['team_logo'])?.toString(),
    );
  }
}
