import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hero_gym/core/routing/routes.dart';
import 'package:hero_gym/core/theming/gym_tokens.dart';
import 'package:hero_gym/features/showcase/data/showcase_pages.dart';
import 'package:hero_gym/features/showcase/logic/showcase_cubit.dart';
import 'package:hero_gym/features/showcase/ui/widgets/showcase_indicator.dart';
import 'package:hero_gym/features/showcase/ui/widgets/showcase_page.dart';

/// مقدمة بصرية قصيرة تشرح المشكلة والحل والأثر قبل دخول العرض التفاعلي.
class ShowcaseScreen extends StatelessWidget {
  const ShowcaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ShowcaseCubit(),
      child: const ShowcaseView(),
    );
  }
}

class ShowcaseView extends StatelessWidget {
  const ShowcaseView({super.key});

  void _start(BuildContext context) {
    Navigator.of(context).pushNamed(Routes.demoHome);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShowcaseCubit, int>(
      builder: (context, index) {
        final cubit = context.read<ShowcaseCubit>();
        final page = kShowcasePages[index];
        return Scaffold(
          appBar: AppBar(
            title: const Text('Hero Gym'),
            actions: [
              TextButton(
                onPressed: () => _start(context),
                child: const Text('تخطي'),
              ),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: AnimatedSwitcher(
                    duration: GymTokens.motionMedium,
                    child: ShowcasePage(key: ValueKey(index), data: page),
                  ),
                ),
                ShowcaseIndicator(count: kShowcasePages.length, index: index),
                const SizedBox(height: GymTokens.spaceLg),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    GymTokens.spaceLg,
                    0,
                    GymTokens.spaceLg,
                    GymTokens.spaceLg,
                  ),
                  child: Row(
                    children: [
                      if (index > 0)
                        IconButton.filledTonal(
                          tooltip: 'السابق',
                          onPressed: cubit.previous,
                          icon: const Icon(Icons.arrow_forward),
                        ),
                      const Spacer(),
                      FilledButton(
                        onPressed: () =>
                            cubit.isLast ? _start(context) : cubit.next(),
                        child: Text(cubit.isLast ? 'ابدأ العرض' : 'التالي'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
