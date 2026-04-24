import 'package:flutter/material.dart';

const _insightImageUrl =
    'https://images.unsplash.com/photo-1515488042361-ee00e0ddd4e4?auto=format&fit=crop&w=1200&q=80';
const _fullRadius = 999.0;

class InsightsView extends StatelessWidget {
  const InsightsView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFCF8),
      appBar: AppBar(title: const Text('Insights')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(_fullRadius),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.network(
                  _insightImageUrl,
                  fit: BoxFit.cover,
                  frameBuilder:
                      (context, child, frame, wasSynchronouslyLoaded) {
                        if (wasSynchronouslyLoaded || frame != null) {
                          return child;
                        }

                        return const _InsightImageFallback();
                      },
                  errorBuilder: (context, error, stackTrace) {
                    return const _InsightImageFallback();
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Smart insight',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Your sleep and activity rhythm look steady today. Keep meals light, hydrate often, and take a short walk when energy feels good.',
              style: textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      Icons.nights_stay_rounded,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Rest stayed consistent compared with your recent baseline.',
                        style: textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InsightImageFallback extends StatelessWidget {
  const _InsightImageFallback();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFE7DC), Color(0xFFE4F6EE)],
        ),
      ),
      child: Center(
        child: Icon(
          Icons.insights_rounded,
          color: Theme.of(context).colorScheme.primary,
          size: 36,
        ),
      ),
    );
  }
}
