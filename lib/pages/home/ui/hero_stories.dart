import 'package:material_ui/material_ui.dart';

import '../../../shared/model/frame_artwork.dart';
import '../../../shared/ui/region_image.dart';

const _stories = [
  (
    title: 'Паста с беконом',
    teaser: 'Готовая еда',
    body: 'Паста с беконом в сливочном соусе.',
    icon: Icons.restaurant_rounded,
    artwork: FrameArtwork.hero,
    color: Color(0xFF9D2549),
  ),
  (
    title: 'Что на обед?',
    teaser: 'Супы и готовые блюда',
    body: 'Борщ с курицей и свежий ржаной хлеб.',
    icon: Icons.soup_kitchen_rounded,
    artwork: FrameArtwork.soup,
    color: Color(0xFF3D644E),
  ),
  (
    title: 'К чаю',
    teaser: 'Сыр и свежий хлеб',
    body: 'Фермерский сыр и ржаной хлеб для перекуса.',
    icon: Icons.coffee_rounded,
    artwork: FrameArtwork.cheese,
    color: Color(0xFF694482),
  ),
];

class HeroStories extends StatefulWidget {
  const HeroStories({
    super.key,
    required this.scroll,
    required this.height,
    required this.onAdd,
  });

  final ScrollController scroll;
  final double height;
  final VoidCallback onAdd;

  @override
  State<HeroStories> createState() => _HeroStoriesState();
}

class _HeroStoriesState extends State<HeroStories> {
  int _index = 0;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: widget.height,
    child: Stack(
      fit: StackFit.expand,
      children: [
        PageView.builder(
          itemCount: _stories.length,
          onPageChanged: (index) => setState(() => _index = index),
          itemBuilder: (context, index) {
            final story = _stories[index];
            return Material(
              color: story.color,
              clipBehavior: Clip.antiAlias,
              child: Semantics(
                button: true,
                child: InkWell(
                  onTap: () => Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      fullscreenDialog: true,
                      builder: (_) => _StoryViewer(initialIndex: index),
                    ),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      AnimatedBuilder(
                        animation: widget.scroll,
                        child: ExcludeSemantics(
                          child: RegionImage(region: story.artwork),
                        ),
                        builder: (context, child) {
                          final offset = widget.scroll.hasClients
                              ? widget.scroll.offset
                              : 0.0;
                          final shift = (offset * .12).clamp(0.0, 40.0);
                          return ClipRect(
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Positioned(
                                  top: shift - 40,
                                  bottom: -shift,
                                  left: 0,
                                  right: 0,
                                  child: child!,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xAD000000),
                              Colors.transparent,
                              Colors.transparent,
                              Color(0xA6000000),
                            ],
                            stops: [0, .31, .68, 1],
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Container(
                          margin: const EdgeInsets.fromLTRB(16, 0, 16, 54),
                          padding: const EdgeInsets.fromLTRB(12, 4, 8, 4),
                          decoration: BoxDecoration(
                            color: const Color(0xC24A3827),
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      story.title,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      story.teaser,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (index == 0)
                                FilledButton(
                                  onPressed: widget.onAdd,
                                  style: FilledButton.styleFrom(
                                    minimumSize: const Size(0, 38),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                  ),
                                  child: const Text('В корзину'),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 30,
          child: Semantics(
            label: 'Баннер ${_index + 1} из ${_stories.length}',
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var index = 0; index < _stories.length; index++)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: index == _index ? Colors.white : Colors.white54,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class _StoryViewer extends StatefulWidget {
  const _StoryViewer({required this.initialIndex});
  final int initialIndex;

  @override
  State<_StoryViewer> createState() => _StoryViewerState();
}

class _StoryViewerState extends State<_StoryViewer> {
  late final _pages = PageController(initialPage: widget.initialIndex);
  late int _index = widget.initialIndex;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: _stories[_index].color,
    body: SafeArea(
      minimum: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              for (var index = 0; index < _stories.length; index++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: LinearProgressIndicator(
                      value: index <= _index ? 1 : 0,
                      color: Colors.white,
                      backgroundColor: Colors.white38,
                    ),
                  ),
                ),
              IconButton(
                tooltip: 'Закрыть истории',
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close, color: Colors.white),
              ),
            ],
          ),
          Expanded(
            child: PageView.builder(
              controller: _pages,
              itemCount: _stories.length,
              onPageChanged: (index) => setState(() => _index = index),
              itemBuilder: (context, index) {
                final story = _stories[index];
                return Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(story.icon, size: 96, color: Colors.white),
                        const SizedBox(height: 24),
                        Text(
                          story.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          story.body,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                tooltip: 'Предыдущая история',
                color: Colors.white,
                disabledColor: Colors.white38,
                onPressed: _index == 0
                    ? null
                    : () => _pages.jumpToPage(_index - 1),
                icon: const Icon(Icons.arrow_back),
              ),
              IconButton(
                tooltip: _index == _stories.length - 1
                    ? 'Завершить просмотр'
                    : 'Следующая история',
                color: Colors.white,
                onPressed: () {
                  if (_index == _stories.length - 1) {
                    Navigator.of(context).pop();
                  } else {
                    _pages.jumpToPage(_index + 1);
                  }
                },
                icon: const Icon(Icons.arrow_forward),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
