import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/resources/assets/gen/assets.gen.dart';
import 'package:wistiq_project/resources/theme/app_sizes.dart';
import 'package:wistiq_project/src/core/utils/screen_util.dart';
import 'package:wistiq_project/src/presentation/home/pages/home_error_page.dart';
import 'package:wistiq_project/src/presentation/home/provider/home_notifier.dart';
import 'package:wistiq_project/src/presentation/home/widget/home_status_card.dart';

class HomeBody extends ConsumerWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeState = ref.watch(homeNotifierProvider);
    return Center(
      child: homeState.when(
        error: (error, stackTrace) => HomeErrorPage(
          error: error.toString(),
          onRetry: () => ref.read(homeNotifierProvider.notifier).refresh(),
        ),
        loading: () =>
            CircularProgressIndicator(), // TODO: change to loading widget
        data: (data) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Column(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Assets.icons.streak.svg(width: 110.w, height: 140.h),
                    Positioned(
                      top: -20.h,
                      right: -30.w,
                      child: Icon(
                        Icons.help_outline,
                        size: 24.sp,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                  ],
                ),
                Text(
                  "${data.streakDate} day",
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                Text(
                  "${data.streakDate}/30 day for make a new look!", // TODO: change 30 to total day
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                HomeStatusCard(
                  title: "TO LEARN",
                  value: "${data.toLearnCount}",
                  color: Theme.of(context).colorScheme.primary,
                ),
                HomeStatusCard(
                  title: "LEARNED",
                  value: "${data.learnedCount}",
                  color: Theme.of(context).colorScheme.primary,
                ),
                HomeStatusCard(
                  title: "MASTERED",
                  value: "${data.masteredCount}",
                  color: Theme.of(context).colorScheme.primary,
                ),
              ],
            ),
            AppSizes.kGapH24,
            GestureDetector(
              onTap: () => ref
                  .read(homeNotifierProvider.notifier)
                  .refresh(), // TODO: navigate to folder page
              child: Container(
                width: 300.w,
                height: 50.h,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(24.r),
                ),
                child: Center(
                  child: Text(
                    "Start Learning",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
              ),
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
