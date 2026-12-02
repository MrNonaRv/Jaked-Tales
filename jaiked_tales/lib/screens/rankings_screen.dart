import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../providers/app_provider.dart';

class RankingsScreen extends StatelessWidget {
  const RankingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final currentUsername = provider.userProfile?.username;
    final allProfiles = provider.allUserProfiles;
    final theme = Theme.of(context);

    // Sort by stars descending to create leaderboard
    final leaderboard = [...allProfiles]
      ..sort((a, b) => b.stars.compareTo(a.stars));


    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Top Readers', style: TextStyle(color: theme.colorScheme.onSurface)),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
              theme.colorScheme.surface,
            ],
          ),
        ),
        child: SafeArea(
          child: leaderboard.isEmpty
              ? const Center(child: Text('No players yet. Be the first!'))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: leaderboard.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final profile = leaderboard[index];
                    final rank = index + 1;
                    final isCurrentUser = profile.username == currentUsername;

                    final cardColor = isCurrentUser
                        ? theme.colorScheme.primaryContainer
                        : theme.colorScheme.surfaceContainerHighest;
                    final textColor = isCurrentUser
                        ? theme.colorScheme.onPrimaryContainer
                        : theme.colorScheme.onSurfaceVariant;

                    String rankEmoji = '';
                    if (rank == 1) {
                      rankEmoji = '🥇';
                    } else if (rank == 2) {
                      rankEmoji = '🥈';
                    } else if (rank == 3) {
                      rankEmoji = '🥉';
                    }

                    return Card(
                      elevation: isCurrentUser ? 8 : 2,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      color: cardColor,
                      child: InkWell(
                        onTap: () => context.push('/user_profile/${profile.username}'),
                        borderRadius: BorderRadius.circular(12),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 40,
                                child: Text(
                                  rankEmoji.isNotEmpty ? rankEmoji : '#$rank',
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: textColor,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  profile.username,
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    fontWeight: isCurrentUser ? FontWeight.bold : FontWeight.normal,
                                    color: textColor,
                                  ),
                                ),
                              ),
                              Text(
                                '${profile.stars} pts',
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: textColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
