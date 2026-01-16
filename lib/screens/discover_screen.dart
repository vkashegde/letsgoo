import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../models/activity.dart';
import '../state/activity_feed_cubit.dart';
import '../state/discover_cubit.dart';
import '../widgets/activity_card.dart';
import '../widgets/activity_mini_card.dart';
import '../widgets/section_header.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const filters = ['All', 'Walks', 'Movies', 'Workouts', 'Trips', 'Work'];

    return BlocBuilder<ActivityFeedCubit, ActivityFeedState>(
      builder: (context, feedState) {
        return BlocBuilder<DiscoverCubit, DiscoverState>(
          builder: (context, discoverState) {
            return SafeArea(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: _buildHeader(context)),
                  SliverToBoxAdapter(child: _buildSearch(context)),
                  SliverToBoxAdapter(
                    child: _buildIntent(context, discoverState.intent),
                  ),
                  SliverToBoxAdapter(
                    child: _buildFilters(
                      context,
                      filters,
                      discoverState.filterIndex,
                    ),
                  ),
                  ..._buildFeedSlivers(context, feedState),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                ],
              ),
            );
          },
        );
      },
    );
  }

  List<Widget> _buildFeedSlivers(
    BuildContext context,
    ActivityFeedState state,
  ) {
    if (state.status == ActivityFeedStatus.loading) {
      return [
        const SliverToBoxAdapter(child: SizedBox(height: 32)),
        const SliverToBoxAdapter(
          child: Center(child: CircularProgressIndicator()),
        ),
      ];
    }

    if (state.status == ActivityFeedStatus.failure) {
      return [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Text(
              state.error ?? 'Unable to load activities right now.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
      ];
    }

    final trending = state.trending;
    final matches = state.matches;
    final repeats = state.repeats;

    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        sliver: SliverToBoxAdapter(
          child: SectionHeader(
            title: 'Trending nearby',
            subtitle: 'Activities with most hype right now',
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => _buildActivityCard(context, trending[index]),
            childCount: trending.length,
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
        sliver: SliverToBoxAdapter(
          child: SectionHeader(
            title: 'Best matched',
            subtitle: 'Smart picks for your vibe',
            actionLabel: 'Shuffle',
          ),
        ),
      ),
      SliverToBoxAdapter(
        child: SizedBox(
          height: 190,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: matches.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final activity = matches[index];
              return ActivityMiniCard(
                activity: activity,
                onTap: () => _openDetail(context, activity),
              );
            },
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        sliver: SliverToBoxAdapter(
          child: SectionHeader(
            title: 'Repeat picks',
            subtitle: 'Because you love these vibes',
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => _buildActivityCard(context, repeats[index]),
            childCount: repeats.length,
          ),
        ),
      ),
    ];
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hey Vikas',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                'Find your next vibe',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.7),
                ),
              ),
            ],
          ),
          const Spacer(),
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_active_outlined)),
          const SizedBox(width: 4),
          const CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(
              'https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg',
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms);
  }

  Widget _buildSearch(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search activity, tag, or crew',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(0.4),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildIntent(BuildContext context, String selectedIntent) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.35),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Live intent',
              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              'Tell the engine what you want right now.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              children: [
                _intentChip(context, 'Looking now', selectedIntent),
                _intentChip(context, 'Planning', selectedIntent),
                _intentChip(context, 'Browsing', selectedIntent),
              ],
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 450.ms).slideY(begin: 0.08, end: 0);
  }

  Widget _buildFilters(BuildContext context, List<String> filters, int filterIndex) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          return ChoiceChip(
            label: Text(filters[index]),
            selected: filterIndex == index,
            onSelected: (_) => context.read<DiscoverCubit>().setFilter(index),
          );
        },
      ),
    );
  }

  Widget _buildActivityCard(BuildContext context, Activity activity) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ActivityCard(activity: activity, onTap: () => _openDetail(context, activity)),
    );
  }

  Widget _intentChip(BuildContext context, String label, String selectedIntent) {
    final theme = Theme.of(context);
    final selected = selectedIntent == label;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => context.read<DiscoverCubit>().setIntent(label),
      selectedColor: theme.colorScheme.primary.withOpacity(0.25),
    );
  }

  void _openDetail(BuildContext context, Activity activity) {
    context.push('/activity', extra: activity);
  }
}
