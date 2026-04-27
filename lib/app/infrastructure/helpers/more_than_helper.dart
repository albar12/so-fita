bool isMoreThan7Days(int unixTime) {
  // kalau unixTime dalam detik → kalikan 1000
  DateTime date = DateTime.fromMillisecondsSinceEpoch(unixTime * 1000);

  DateTime now = DateTime.now();

  Duration diff = now.difference(date);

  return diff.inDays >= 7;
}
