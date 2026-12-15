import 'package:material_ui/material_ui.dart';
import 'package:media_editor/buildin_templates.dart';
import 'package:media_editor/core/models/command_template.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_template_list_page.dart';
import 'package:media_editor/ui/build_context_x.dart';
import 'package:media_editor/ui/components/t_text.dart';

class BuildinTemplateSliverList extends StatefulWidget {
  const new({super.key});

  @override
  State<BuildinTemplateSliverList> createState() =>
      _BuildinTemplateSliverListState();
}

class _BuildinTemplateSliverListState extends State<BuildinTemplateSliverList> {
  // @override
  // void initState() {
  //   super.initState();
  //   _buildinTemplates.sortTitle(a2z: _sortA2b);
  //   setState(() {});
  // }

  // bool _showSearch = false;
  // bool _sortA2b = true;
  // List<CommandTemplate> _result = [];
  // final _searchCon = TextEditingController();

  // void _onSearch(String val) {
  //   if (val.isEmpty) return;
  //   _result = buildinTemplates
  //       .where((e) => e.title.upper.contains(val.upper))
  //       .toList();
  //   setState(() {});
  // }

  // void _sortTemplate() {
  //   _sortA2b = !_sortA2b;
  //   _buildinTemplates.sortTitle(a2z: _sortA2b);
  //   setState(() {});
  // }

  @override
  Widget build(BuildContext context) {
    final result = buildinTemplates;

    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(child: _header()),
        // if (_showSearch) SliverToBoxAdapter(child: _search()),
        _listWidget(result),
        SliverToBoxAdapter(child: SizedBox(height: 80)),
      ],
    );
  }

  SliverList _listWidget(List<CommandTemplateGroup> result) {
    return SliverList.builder(
      itemCount: result.length,
      itemBuilder: (context, index) {
        return _listItem(result[index]);
      },
    );
  }

  // Widget _search() => Padding(
  //   padding: const EdgeInsets.all(8.0),
  //   child: SearchBar(
  //     controller: _searchCon,
  //     shape: WidgetStatePropertyAll(
  //       RoundedRectangleBorder(borderRadius: .circular(14)),
  //     ),
  //     hintText: 'Search Templates...',
  //     onChanged: _onSearch,
  //     trailing: [
  //       IconButton(
  //         onPressed: () {
  //           _searchCon.text = '';
  //         },
  //         icon: Icon(Icons.clear_all_outlined),
  //       ),
  //     ],
  //   ),
  // );

  Padding _header() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        spacing: 5,
        children: [
          TText.heading('BuildIn Template'),
          Container(
            padding: .symmetric(vertical: 2, horizontal: 4),
            decoration: BoxDecoration(
              color: context.colorScheme.tertiary,
              borderRadius: .circular(20),
            ),
            child: Text(
              '${buildinTemplates.length}',
              style: TextStyle(
                fontSize: 18,
                fontWeight: .bold,
                color: context.colorScheme.onTertiary,
              ),
            ),
          ),
          // Spacer(),
          // IconButton(
          //   onPressed: () {
          //     setState(() {
          //       _showSearch = !_showSearch;
          //     });
          //   },
          //   icon: Icon(
          //     _showSearch ? Icons.search_off_outlined : Icons.search_outlined,
          //   ),
          // ),
          // IconButton(
          //   onPressed: _sortTemplate,
          //   icon: Icon(Icons.sort_by_alpha_outlined),
          // ),
          // SizedBox(width: 10),
        ],
      ),
    );
  }

  Widget _listItem(CommandTemplateGroup group) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          context.push(
            builder: (context) => CommandTemplateListPage(
              title: group.title,
              templates: group.templates,
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              // Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  _getGroupIcon(group.title),
                  color: colorScheme.onSecondaryContainer,
                  size: 24,
                ),
              ),

              const SizedBox(width: 14),

              // Title & Description
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      group.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      group.description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              // Template Count & Arrow
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${group.templates.length}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: colorScheme.onSurfaceVariant,
                    size: 20,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getGroupIcon(String title) {
    return switch (title) {
      'Video to Audio' => Icons.video_file_outlined,
      'Audio to Audio' => Icons.audio_file_outlined,
      'Video to Video' => Icons.movie_creation_outlined,
      'Video to Image' => Icons.image_outlined,
      'Video to Animation' => Icons.gif_box_outlined,
      'Image Conversion' => Icons.photo_library_outlined,
      'Video Compression' => Icons.compress_outlined,
      'Audio Compression' => Icons.graphic_eq_rounded,
      'Video Editing' => Icons.video_settings_outlined,
      'Audio Editing' => Icons.tune_rounded,
      'Audio Channels' => Icons.surround_sound_outlined,
      _ => Icons.folder_outlined,
    };
  }
}
