import 'package:fread/bootstrap.dart';
import 'package:fread/config/env_config.dart';

Future<void> main() => bootstrap(
  EnvConfig.appEnv == 'prod'
      ? Flavor.prod
      : EnvConfig.appEnv == 'staging'
      ? Flavor.staging
      : Flavor.dev,
);
