import 'package:clean_arc/features/authentication/presentation/blocs/authentication_bloc.dart';
import 'package:clean_arc/presentation/blocs/app/app_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.light_mode),
            onPressed: () => BlocProvider.of<AppBloc>(
              context,
            ).add(AppEvent.appThemeToggled(themeMode: ThemeMode.light)),
          ),
          IconButton(
            icon: const Icon(Icons.dark_mode),
            onPressed: () => BlocProvider.of<AppBloc>(
              context,
            ).add(AppEvent.appThemeToggled(themeMode: ThemeMode.dark)),
          ),
          IconButton(
            icon: const Icon(Icons.settings_system_daydream),
            onPressed: () => BlocProvider.of<AppBloc>(
              context,
            ).add(AppEvent.appThemeToggled(themeMode: ThemeMode.system)),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              BlocProvider.of<AuthBloc>(
                context,
              ).add(AuthEvent.logoutRequested());
            },
          ),
        ],
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthUnauthenticated) {
            context.go('/login');
          } else if (state is AuthError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, authState) {
          if (authState is AuthProcessing) {
            return const Center(child: CircularProgressIndicator());
          }
          if (authState is AuthAuthenticated) {
            return BlocBuilder<AppBloc, AppState>(
              builder: (context, appState) {
                return Column(
                  children: [
                    Expanded(
                      child: Center(
                        child: Text(
                          'Welcome, ${authState.user.name ?? authState.user.email}!',
                        ),
                      ),
                    ),
                    BottomNavigationBar(
                      currentIndex: appState.selectedBottomNavIndex,
                      onTap: (index) {
                        BlocProvider.of<AppBloc>(
                          context,
                        ).add(AppEvent.appBottomNavIndexUpdated(index: index));
                      },
                      items: const [
                        BottomNavigationBarItem(
                          icon: Icon(Icons.home),
                          label: 'Home',
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(Icons.settings),
                          label: 'Settings',
                        ),
                      ],
                    ),
                  ],
                );
              },
            );
          }
          return const Center(child: Text('Please log in.'));
        },
      ),
    );
  }
}
