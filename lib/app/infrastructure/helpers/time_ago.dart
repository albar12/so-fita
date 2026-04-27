String timeAgo(int timestampMillis) {
  final now = DateTime.now();
  final date = DateTime.fromMillisecondsSinceEpoch(timestampMillis);
  final difference = now.difference(date);

  if (difference.inSeconds < 60) {
    return 'Just Now';
  } else if (difference.inMinutes < 60) {
    return '${difference.inMinutes} Minute Ago';
  } else if (difference.inHours < 24) {
    return '${difference.inHours} Hour Ago';
  } else if (difference.inDays < 7) {
    return '${difference.inDays} Day Ago';
  } else if (difference.inDays < 30) {
    int weeks = (difference.inDays / 7).floor();
    return '$weeks Week Ago';
  } else if (difference.inDays < 365) {
    int months = (difference.inDays / 30).floor();
    return '$months Month Ago';
  } else {
    int years = (difference.inDays / 365).floor();
    return '$years Year Ago';
  }
}
