import 'package:wistiq_project/flavor_config.dart';
import 'package:wistiq_project/main_common.dart';

void main(List<String> args) {
  mainCommon(flavor: Flavor.prod, baseUrl: 'https://production.api.com', name: 'production');
}