// features/chat/presentation/views/widgets/stories.dart
import 'package:flutter/material.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/size_utils.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/features/chat/data/model/getlistofchat.dart';

class Stories extends StatelessWidget {
  final List<Chats> chats; 
  const Stories({super.key, required this.chats});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: chats.length,
        separatorBuilder: (_, __) => SizedBox(width: 16.h),
        itemBuilder: (context, index) {
          final chat = chats[index];
          final office = chat.office;
          if (office == null) return const SizedBox();

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StoryScrollPage(
                    chats: chats,
                    initialIndex: index,
                  ),
                ),
              );
            },
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.green, width: 2),
                  ),
                  child: Hero(
                    tag: 'story_${office.id}', // Tag فريد لكل مكتب
                    child: ClipOval(
                      child: Image.network(
                        office.image ?? "",
                        height: 65,
                        width: 65,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return const SizedBox(
                            height: 65,
                            width: 65,
                            child: Center(
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stack) =>
                            const Icon(Icons.error, size: 40),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  width: 70, // تحديد عرض ثابت للاسم تحت الصورة
                  child: Text(
                    office.name != null 
                        ? (office.name!.length > 10 
                            ? office.name!.substring(0, 10) + "…" 
                            : office.name!) 
                        : "",
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyleHelper.instance.body12.copyWith(
                      color: appTheme.colorFF4D6A,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// -----------------------------------------
class StoryScrollPage extends StatefulWidget {
  final List<Chats> chats;
  final int initialIndex;

  const StoryScrollPage({
    super.key,
    required this.chats,
    required this.initialIndex,
  });

  @override
  State<StoryScrollPage> createState() => _StoryScrollPageState();
}

class _StoryScrollPageState extends State<StoryScrollPage> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        controller: _pageController,
        itemCount: widget.chats.length,
        itemBuilder: (context, index) {
          final chat = widget.chats[index];
          final office = chat.office;
          if (office == null) return const SizedBox();

          return GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Center(
              child: Hero(
                tag: 'story_${office.id}', 
                child: Image.network(
                  office.image ?? "",
                  fit: BoxFit.contain,
                  width: double.infinity,
                  height: double.infinity,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return const Center(child: CircularProgressIndicator());
                  },
                  errorBuilder: (context, error, stack) =>
                      const Center(child: Icon(Icons.error, size: 50, color: Colors.white)),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
