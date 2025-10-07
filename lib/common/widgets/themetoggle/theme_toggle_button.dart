import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/presentation/choose_mode/bloc/theme_cubit.dart';

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, state) {
        return IconButton(
          icon: Icon(
            state == ThemeMode.dark ? Icons.dark_mode : Icons.light_mode,
            color: state == ThemeMode.dark ? Colors.white : Colors.black,
            size: 28,
          ),
          onPressed: () {
            final newMode =
                state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
            context.read<ThemeCubit>().updateTheme(newMode);
          },
        );
      },
    );
  }
}
