/// Localized strings used by `DateTime.timeAgo`.
///
/// Extend this class (or [EnTimeAgoMessages]) and register it with
/// [TimeAgoMessages.register] to add or override a language.
abstract class TimeAgoMessages {
  const TimeAgoMessages();

  /// wraps a relative [text] for a past date, e.g. `5 minutes` -> `5 minutes ago`
  String past(String text);

  /// wraps a relative [text] for a future date, e.g. `5 minutes` -> `in 5 minutes`
  String future(String text);

  String seconds(int n);
  String get aMinute;
  String minutes(int n);
  String get anHour;
  String hours(int n);
  String get aDay;
  String days(int n);
  String get aMonth;
  String months(int n);

  static final Map<String, TimeAgoMessages> _registry = {
    'en': const EnTimeAgoMessages(),
    'es': const EsTimeAgoMessages(),
    'fr': const FrTimeAgoMessages(),
    'de': const DeTimeAgoMessages(),
  };

  /// registers (or replaces) the messages for a language code, e.g. `ne`
  static void register(String languageCode, TimeAgoMessages messages) {
    _registry[languageCode.toLowerCase()] = messages;
  }

  /// messages for [languageCode], falling back to English
  static TimeAgoMessages of(String? languageCode) {
    return _registry[languageCode?.toLowerCase()] ?? _registry['en']!;
  }
}

class EnTimeAgoMessages extends TimeAgoMessages {
  const EnTimeAgoMessages();

  String _p(int n, String unit) => '$n $unit${n == 1 ? '' : 's'}';

  @override
  String past(String text) => '$text ago';
  @override
  String future(String text) => 'in $text';
  @override
  String seconds(int n) => _p(n, 'second');
  @override
  String get aMinute => 'a minute';
  @override
  String minutes(int n) => _p(n, 'minute');
  @override
  String get anHour => 'an hour';
  @override
  String hours(int n) => _p(n, 'hour');
  @override
  String get aDay => 'a day';
  @override
  String days(int n) => _p(n, 'day');
  @override
  String get aMonth => 'a month';
  @override
  String months(int n) => _p(n, 'month');
}

class EsTimeAgoMessages extends TimeAgoMessages {
  const EsTimeAgoMessages();

  @override
  String past(String text) => 'hace $text';
  @override
  String future(String text) => 'en $text';
  @override
  String seconds(int n) => '$n ${n == 1 ? 'segundo' : 'segundos'}';
  @override
  String get aMinute => 'un minuto';
  @override
  String minutes(int n) => '$n ${n == 1 ? 'minuto' : 'minutos'}';
  @override
  String get anHour => 'una hora';
  @override
  String hours(int n) => '$n ${n == 1 ? 'hora' : 'horas'}';
  @override
  String get aDay => 'un día';
  @override
  String days(int n) => '$n ${n == 1 ? 'día' : 'días'}';
  @override
  String get aMonth => 'un mes';
  @override
  String months(int n) => '$n ${n == 1 ? 'mes' : 'meses'}';
}

class FrTimeAgoMessages extends TimeAgoMessages {
  const FrTimeAgoMessages();

  @override
  String past(String text) => 'il y a $text';
  @override
  String future(String text) => 'dans $text';
  @override
  String seconds(int n) => '$n ${n == 1 ? 'seconde' : 'secondes'}';
  @override
  String get aMinute => 'une minute';
  @override
  String minutes(int n) => '$n ${n == 1 ? 'minute' : 'minutes'}';
  @override
  String get anHour => 'une heure';
  @override
  String hours(int n) => '$n ${n == 1 ? 'heure' : 'heures'}';
  @override
  String get aDay => 'un jour';
  @override
  String days(int n) => '$n ${n == 1 ? 'jour' : 'jours'}';
  @override
  String get aMonth => 'un mois';
  @override
  String months(int n) => '$n mois';
}

class DeTimeAgoMessages extends TimeAgoMessages {
  const DeTimeAgoMessages();

  @override
  String past(String text) => 'vor $text';
  @override
  String future(String text) => 'in $text';
  @override
  String seconds(int n) => '$n ${n == 1 ? 'Sekunde' : 'Sekunden'}';
  @override
  String get aMinute => 'einer Minute';
  @override
  String minutes(int n) => '$n ${n == 1 ? 'Minute' : 'Minuten'}';
  @override
  String get anHour => 'einer Stunde';
  @override
  String hours(int n) => '$n ${n == 1 ? 'Stunde' : 'Stunden'}';
  @override
  String get aDay => 'einem Tag';
  @override
  String days(int n) => '$n ${n == 1 ? 'Tag' : 'Tagen'}';
  @override
  String get aMonth => 'einem Monat';
  @override
  String months(int n) => '$n ${n == 1 ? 'Monat' : 'Monaten'}';
}
