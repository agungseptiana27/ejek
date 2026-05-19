import 'package:flutter/material.dart';
import 'package:my_ca/core/theme/core_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'features/profile/presentation/bloc/profile_bloc.dart';
import 'injection.dart';
import 'observer.dart';
import 'routes/my_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  await init();

  Bloc.observer = MyObserver();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => myinjection<ProfileBloc>()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: CoreTheme.lightTheme,
        routerConfig: MyRouter.router,
      ),
    );
  }
}
