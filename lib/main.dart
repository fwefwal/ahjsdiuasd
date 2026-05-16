import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:repository_template/data/remote_datasource/remote_datasource.dart';
import 'package:repository_template/ui/screens/entrypoint.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: 'assets/app.env');
  RemoteDataSource.fetchCurrencyCourse();
  runApp(const App());
}


