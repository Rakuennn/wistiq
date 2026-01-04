import 'package:wistiq_project/flavor_config.dart';
import 'package:wistiq_project/main_common.dart';

void main(List<String> args) {
  mainCommon(flavor: Flavor.staging, baseUrl: 'https://staging.api.com', name: 'staging');
}