import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'router/app_router.dart';
import 'services/activity_repository.dart';
import 'state/activity_feed_cubit.dart';
import 'state/app_cubit.dart';
import 'state/availability_cubit.dart';
import 'state/create_activity_cubit.dart';
import 'state/discover_cubit.dart';
import 'state/navigation_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'theme/app_theme.dart';

class LetsGooApp extends StatelessWidget {
  const LetsGooApp({super.key, required this.appCubit});

  final AppCubit appCubit;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: appCubit),
        BlocProvider(
          create: (_) =>
              ActivityFeedCubit(repository: ActivityRepository(client: Supabase.instance.client))
                ..load(),
        ),
        BlocProvider(create: (_) => NavigationCubit()),
        BlocProvider(create: (_) => DiscoverCubit()),
        BlocProvider(create: (_) => CreateActivityCubit()),
        BlocProvider(create: (_) => AvailabilityCubit()),
      ],
      child: MaterialApp.router(
        title: 'Lets Goo',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme(GoogleFonts.spaceGroteskTextTheme()),
        routerConfig: AppRouter.build(appCubit),
      ),
    );
  }
}
