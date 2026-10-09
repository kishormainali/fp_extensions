import 'package:flutter/material.dart';
import 'package:fp_extensions/fp_extensions.dart';
import 'package:intl/intl.dart';

extension DateTimeUtils on DateTime {
  /// year month day
  String ymd([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.yMd(locale?.languageCode).format(date);
  }

  /// day of month
  String d([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.d(locale?.languageCode).format(date);
  }

  /// day of week
  String weekday([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.EEEE(locale?.languageCode).format(date);
  }

  /// day of week short
  String weekDayShort([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.E(locale?.languageCode).format(date);
  }

  /// month name
  String m([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.LLLL(locale?.languageCode).format(date);
  }

  /// month name short
  String monthShort([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.LLL(locale?.languageCode).format(date);
  }

  /// month in number
  String monthInNumber([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.M(locale?.languageCode).format(date);
  }

  /// hour minute and seconds
  String jms([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.jms(locale?.languageCode).format(date);
  }

  /// year month day format
  String yyMMdd({Locale? locale, String? timeZoneOffset}) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat('yy/MM/dd', locale?.languageCode).format(date);
  }

  /// EEE, M/d/y format
  String yMEd([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.yMEd(locale?.languageCode).format(date);
  }

  /// hour minute format
  String jm([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.jm(locale?.languageCode).format(date);
  }

  /// format with custom pattern
  String format(String pattern, [Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat(pattern, locale?.languageCode).format(date);
  }

  /// English ordinal suffix for the day of month: st, nd, rd or th
  String ordinalSuffix([String? timeZoneOffset]) {
    final d = _withTimeZoneOffset(timeZoneOffset, this).day;
    if (d >= 11 && d <= 13) return 'th';
    return switch (d % 10) {
      1 => 'st',
      2 => 'nd',
      3 => 'rd',
      _ => 'th',
    };
  }

  /// day of month with English ordinal suffix, e.g. 1st, 2nd, 3rd, 4th
  String ordinalDay([String? timeZoneOffset]) {
    final date = _withTimeZoneOffset(timeZoneOffset, this);
    return '${date.day}${date.ordinalSuffix()}';
  }

  /// format with custom pattern where the unquoted token `do` renders the
  /// day of month with an English ordinal suffix.
  ///
  /// e.g. `MMMM do, y` -> `December 1st, 2025`
  String formatOrdinal(
    String pattern, [
    Locale? locale,
    String? timeZoneOffset,
  ]) {
    final date = _withTimeZoneOffset(timeZoneOffset, this);
    final suffix = date.ordinalSuffix();
    // match quoted literals first so 'do' inside quotes is left untouched
    final resolved = pattern.replaceAllMapped(
      RegExp(r"'[^']*'|do"),
      (m) => m[0] == 'do' ? "d'$suffix'" : m[0]!,
    );
    return DateFormat(resolved, locale?.languageCode).format(date);
  }

  /// year format
  String y([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.y(locale?.languageCode).format(date);
  }

  /// year month format
  String yM([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.yM(locale?.languageCode).format(date);
  }

  /// year month day format
  String yMd([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.yMd(locale?.languageCode).format(date);
  }

  /// year month format
  String yMMM([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.yMMM(locale?.languageCode).format(date);
  }

  /// year month day format
  String yMMMd([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.yMMMd(locale?.languageCode).format(date);
  }

  /// year month day format with weekday
  String yMMMEd([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.yMMMEd(locale?.languageCode).format(date);
  }

  /// year month format with full month name
  String yMMMM([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.yMMMM(locale?.languageCode).format(date);
  }

  /// year month day format with full month name
  String yMMMMd([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.yMMMMd(locale?.languageCode).format(date);
  }

  /// year month day format with full month name and weekday
  String yMMMMEEEEd([Locale? locale, String? timeZoneOffset]) {
    DateTime date = _withTimeZoneOffset(timeZoneOffset, this);
    return DateFormat.yMMMMEEEEd(locale?.languageCode).format(date);
  }

  /// add days to current date
  DateTime addDays(int days, [bool utc = false]) {
    if (utc) {
      return toUtc().add(Duration(days: days));
    }
    return add(Duration(days: days));
  }

  /// add hours to current date
  DateTime addHours(int hours, [bool utc = false]) {
    if (utc) {
      return toUtc().add(Duration(hours: hours));
    }
    return add(Duration(hours: hours));
  }

  /// add minutes to current date
  DateTime addMinutes(int minutes, [bool utc = false]) {
    if (utc) {
      return toUtc().add(Duration(minutes: minutes));
    }
    return add(Duration(minutes: minutes));
  }

  /// add seconds to current date
  DateTime addSeconds(int seconds, [bool utc = false]) {
    if (utc) {
      return toUtc().add(Duration(seconds: seconds));
    }
    return add(Duration(seconds: seconds));
  }

  /// subtract days from current date
  DateTime subtractDays(int days, [bool utc = false]) {
    if (utc) {
      return toUtc().subtract(Duration(days: days));
    }
    return subtract(Duration(days: days));
  }

  /// subtract hours from current date
  DateTime subtractHours(int hours, [bool utc = false]) {
    if (utc) {
      return toUtc().subtract(Duration(hours: hours));
    }
    return subtract(Duration(hours: hours));
  }

  /// subtract minutes from current date
  DateTime subtractMinutes(int minutes, [bool utc = false]) {
    if (utc) {
      return toUtc().subtract(Duration(minutes: minutes));
    }
    return subtract(Duration(minutes: minutes));
  }

  /// subtract seconds from current date
  DateTime subtractSeconds(int seconds, [bool utc = false]) {
    if (utc) {
      return toUtc().subtract(Duration(seconds: seconds));
    }
    return subtract(Duration(seconds: seconds));
  }

  /// parse string to DateTime
  static DateTime formatParse(
    String inputString, [
    String pattern = DateFormat.YEAR_NUM_MONTH_DAY,
    String? locale,
  ]) {
    return DateFormat(
      pattern,
      locale,
    ).parseLoose(inputString);
  }

  /// return true if date is today
  static bool isToday(DateTime date, [String? timeZoneOffset]) {
    final now = _withTimeZoneOffset(timeZoneOffset, DateTime.now());
    return DateUtils.isSameDay(date, now);
  }

  /// return time stamp string
  String get timestamp {
    return DateFormat('hh:mm:ss.SSS').format(this);
  }

  /// return relative time string, localized by [locale].
  ///
  /// Past dates read `5 minutes ago`, future dates `in 5 minutes`. Dates a
  /// year or more away fall back to a localized `yMd` date.
  ///
  /// Languages are provided by [TimeAgoMessages] (en, es, fr, de built in);
  /// add more with [TimeAgoMessages.register] or pass [messages] directly.
  /// [pastSuffix] / [futurePrefix] override the locale's wording, and an empty
  /// string drops it.
  ///
  /// [timeZoneOffset] is kept for API compatibility; elapsed time is the same
  /// in every time zone so it does not affect the result.
  String timeAgo([
    Locale? locale,
    String? timeZoneOffset,
    String? pastSuffix,
    String? futurePrefix,
    TimeAgoMessages? messages,
  ]) {
    final m = messages ?? TimeAgoMessages.of(locale?.languageCode);
    final diff = millisecondsSinceEpoch - DateTime.now().millisecondsSinceEpoch;
    final isFuture = diff > 0;
    final elapsed = diff.abs();

    final num seconds = elapsed / 1000;
    final num minutes = seconds / 60;
    final num hours = minutes / 60;
    final num days = hours / 24;
    final num months = days / 30;

    final String text;
    if (seconds < 45) {
      text = m.seconds(seconds.round());
    } else if (seconds < 90) {
      text = m.aMinute;
    } else if (minutes < 45) {
      text = m.minutes(minutes.round());
    } else if (minutes < 90) {
      text = m.anHour;
    } else if (hours < 24) {
      text = m.hours(hours.round());
    } else if (hours < 48) {
      text = m.aDay;
    } else if (days < 30) {
      text = m.days(days.round());
    } else if (days < 60) {
      text = m.aMonth;
    } else if (days < 365) {
      text = m.months(months.round());
    } else {
      return DateFormat.yMd(locale?.languageCode).format(this);
    }

    if (isFuture) {
      if (futurePrefix == null) return m.future(text);
      return futurePrefix.isEmpty ? text : '$futurePrefix $text';
    }
    if (pastSuffix == null) return m.past(text);
    return pastSuffix.isEmpty ? text : '$text $pastSuffix';
  }

  /// return fiscal year from date
  String fiscalYear(
    int startMonth, {
    int startDay = 1,
    FiscalYearFormat format = FiscalYearFormat.slashShort,
    bool usePrefix = false,
  }) {
    if (month > startMonth || (month == startMonth && day >= startDay)) {
      return format.format(
        year.toString(),
        (year + 1).toString(),
        usePrefix: usePrefix,
      );
    } else {
      return format.format(
        (year - 1).toString(),
        year.toString(),
        usePrefix: usePrefix,
      );
    }
  }

  /// return current fiscal year
  static String currentFiscalYear(
    int startMonth, {
    int startDay = 1,
    FiscalYearFormat format = FiscalYearFormat.slashShort,
    bool usePrefix = false,
  }) {
    final date = DateTime.now();
    if (date.month > startMonth ||
        (date.month == startMonth && date.day >= startDay)) {
      return format.format(
        date.year.toString(),
        (date.year + 1).toString(),
        usePrefix: usePrefix,
      );
    } else {
      return format.format(
        (date.year - 1).toString(),
        date.year.toString(),
        usePrefix: usePrefix,
      );
    }
  }
}

DateTime _withTimeZoneOffset(String? timeZoneOffset, DateTime dateTime) {
  /// Convert time zone offset string to DateTime
  if (timeZoneOffset == null || timeZoneOffset.isEmpty) {
    return dateTime;
  }

  /// Remove 'UTC' prefix if present
  if (timeZoneOffset.startsWithIgnoreCase('UTC')) {
    timeZoneOffset = timeZoneOffset.substring(3);
  }

  /// Match time zone offset in the format of +hh:mm or -hh:mm
  final regex = RegExp(r'^([+-])(\d{2}):?(\d{2})$');
  final match = regex.firstMatch(timeZoneOffset);
  if (match != null) {
    final sign = match.group(1);
    final hours = int.parse(match.group(2)!);
    final minutes = int.parse(match.group(3)!);
    final offset = sign == '+' ? 1 : -1;
    final totalMinutes = offset * (hours * 60 + minutes);
    return dateTime.toUtc().add(Duration(minutes: totalMinutes));
  }

  /// If the time zone offset format is invalid, return the original dateTime
  return dateTime;
}

enum FiscalYearFormat {
  /// 2020-2021
  hyphen,

  /// 2020/2021
  slash,

  /// 2020-21
  hyphenShort,

  /// 2020/21
  slashShort,

  /// 20
  singleShort,

  /// 2020
  single;

  /// format fiscal year
  String format(
    String startYear,
    String endYear, {
    bool usePrefix = false,
  }) {
    String substring(String year) {
      return year.substring(2, year.length);
    }

    String text = switch (this) {
      FiscalYearFormat.hyphen => '$startYear-$endYear',
      FiscalYearFormat.slash => '$startYear/$endYear',
      FiscalYearFormat.hyphenShort =>
        '${substring(startYear)}-${substring(endYear)}',
      FiscalYearFormat.slashShort =>
        '${substring(startYear)}/${substring(endYear)}',
      FiscalYearFormat.singleShort => substring(startYear),
      FiscalYearFormat.single => startYear,
    };
    if (usePrefix) {
      text = 'FY $text';
    }
    return text;
  }
}
