import 'package:latlong2/latlong.dart';

import '/path.dart';

class MerchantLocationModel {
  final JobOrderModel jobOrder;
  final LatLng location;
  MerchantLocationModel({required this.jobOrder, required this.location});
}
