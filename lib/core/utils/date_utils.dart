import 'package:intl/intl.dart';

abstract final class DateUtilsFread {
  static String formatDate(DateTime? value, {String locale = 'en'}) =>
      value == null ? '—' : DateFormat.yMMMd(locale).format(value.toLocal());

  static String formatShortDate(DateTime? value, {String locale = 'en'}) =>
      value == null ? '—' : DateFormat.MMMd(locale).format(value.toLocal());

  static String formatTime(DateTime? value) =>
      value == null ? '—' : DateFormat.Hm().format(value.toLocal());

  static String relative(DateTime? value, {String locale = 'en'}) {
    if (value == null) return '—';
    final now = DateTime.now();
    final delta = now.difference(value.toLocal());
    final indonesian = locale.toLowerCase().startsWith('id');

    if (delta.inSeconds < 60) {
      return indonesian ? 'baru saja' : 'just now';
    }
    if (delta.inMinutes < 60) {
      return indonesian
          ? '${delta.inMinutes} mnt lalu'
          : '${delta.inMinutes}m ago';
    }
    if (delta.inHours < 24) {
      return indonesian ? '${delta.inHours} jam lalu' : '${delta.inHours}h ago';
    }
    if (delta.inDays < 7) {
      return indonesian ? '${delta.inDays} hari lalu' : '${delta.inDays}d ago';
    }
    return formatShortDate(value, locale: locale);
  }

  static String iso(DateTime? value) =>
      value == null ? '' : value.toUtc().toIso8601String();

  static DateTime? parseIso(Object? value) {
    if (value is! String || value.isEmpty) return null;
    return DateTime.tryParse(value)?.toUtc();
  }

  static String readingMinutesLabel(int minutes, {String locale = 'en'}) {
    if (minutes <= 0) return '—';
    final indonesian = locale.toLowerCase().startsWith('id');
    return indonesian ? '$minutes mnt' : '$minutes min';
  }

  static String daysLabel(int days, {String locale = 'en'}) {
    final indonesian = locale.toLowerCase().startsWith('id');
    if (days <= 0) return indonesian ? 'Semua' : 'All';
    if (indonesian) return '$days hari';
    return '$days ${days == 1 ? 'day' : 'days'}';
  }
}
