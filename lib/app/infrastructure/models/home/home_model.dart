class HomeModel {
  final int received;
  final int done;
  final int outStanding;
  final int tunda;
  final int outSla;
  final int inSla;
  final List<ChartModel> chartModel;

  HomeModel({
    required this.received,
    required this.done,
    required this.outStanding,
    required this.tunda,
    required this.outSla,
    required this.inSla,
    required this.chartModel,
  });

  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      received: json['received'],
      done: json['done'],
      outStanding: json['out_standing'],
      tunda: json['tunda'],
      outSla: json['out_sla'],
      inSla: json['in_sla'],
      chartModel: List<ChartModel>.from(json['chart'].map((x) => ChartModel.fromJson(x))),
    );
  }

  static HomeModel toEmpty() {
    var charts = [ChartModel.toEmpty()];
    return HomeModel(
      received: 0,
      done: 0,
      outStanding: 0,
      tunda: 0,
      outSla: 0,
      inSla: 0,
      chartModel: charts,
    );
  }
}

class ChartModel {
  final String title;
  final List<ChartItemsModel> items;
  ChartModel({required this.title, required this.items});

  factory ChartModel.fromJson(Map<String, dynamic> json) {
    return ChartModel(
      title: json['title'],
      items: List<ChartItemsModel>.from(json['items'].map((x) => ChartItemsModel.fromJson(x))),
    );
  }

  static ChartModel toEmpty() {
    List<ChartItemsModel> items = [
      ChartItemsModel(status: "active", percentage: 0),
      ChartItemsModel(status: "gagal", percentage: 0),
      ChartItemsModel(status: "tunda", percentage: 0),
      ChartItemsModel(status: "done", percentage: 0),
      ChartItemsModel(status: "kendala", percentage: 0),
    ];
    return ChartModel(title: "Chart", items: items);
  }
}

class ChartItemsModel {
  final String status;
  final int percentage;

  ChartItemsModel({required this.status, required this.percentage});

  factory ChartItemsModel.fromJson(Map<String, dynamic> json) {
    return ChartItemsModel(status: json['status'], percentage: json['percentage']);
  }
}
