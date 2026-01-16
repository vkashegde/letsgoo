import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../state/create_activity_cubit.dart';

class CreateActivityScreen extends StatefulWidget {
  const CreateActivityScreen({super.key});

  @override
  State<CreateActivityScreen> createState() => _CreateActivityScreenState();
}

class _CreateActivityScreenState extends State<CreateActivityScreen> {
  late final TextEditingController _titleController;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<CreateActivityCubit>();
    _titleController = TextEditingController(text: cubit.state.title);
    _titleController.addListener(() => cubit.setTitle(_titleController.text));
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocBuilder<CreateActivityCubit, CreateActivityState>(
      builder: (context, state) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Create a vibe',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Post an activity, set the rules, and let matching do the rest.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                  ),
                ),
                const SizedBox(height: 20),
                _sectionCard(
                  theme,
                  title: 'Activity basics',
                  child: Column(
                    children: [
                      TextField(
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: 'Activity title',
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _infoTile(
                              theme,
                              icon: Icons.schedule_outlined,
                              label: 'Time',
                              value: 'Today · 6:30 PM',
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _infoTile(
                              theme,
                              icon: Icons.place_outlined,
                              label: 'Location',
                              value: 'Bandstand',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _sectionCard(
                  theme,
                  title: 'Group preferences',
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: _groupChip(context, '1-to-1', state)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _groupChip(context, 'Small group', state),
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: _groupChip(context, 'Open group', state)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SwitchListTile.adaptive(
                        value: state.openGroup,
                        onChanged: (value) =>
                            context.read<CreateActivityCubit>().setOpenGroup(value),
                        title: const Text('Auto-approve joins'),
                        subtitle:
                            const Text('Let matches join without manual review.'),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _sectionCard(
                  theme,
                  title: 'Intent & tags',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        children: [
                          _intentChip(context, 'Looking now', state),
                          _intentChip(context, 'Planning', state),
                          _intentChip(context, 'Browsing', state),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: const [
                          Chip(label: Text('walk')),
                          Chip(label: Text('food')),
                          Chip(label: Text('sunset')),
                          Chip(label: Text('low-key')),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text('Publish activity'),
                  ),
                ),
              ],
            ).animate().fadeIn(duration: 380.ms).slideY(begin: 0.05, end: 0),
          ),
        );
      },
    );
  }

  Widget _sectionCard(ThemeData theme, {required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: theme.colorScheme.surfaceVariant.withOpacity(0.35),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _infoTile(
    ThemeData theme, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: theme.colorScheme.surface.withOpacity(0.4),
      ),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.secondary),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: theme.textTheme.bodySmall),
              Text(
                value,
                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _groupChip(
    BuildContext context,
    String label,
    CreateActivityState state,
  ) {
    final selected = state.groupType == label;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) =>
          context.read<CreateActivityCubit>().setGroupType(label),
    );
  }

  Widget _intentChip(
    BuildContext context,
    String label,
    CreateActivityState state,
  ) {
    final selected = state.intent == label;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => context.read<CreateActivityCubit>().setIntent(label),
    );
  }
}
