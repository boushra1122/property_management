import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:property_management/cache/cache_healper.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/core/widgets/custom_confirm_dialog.dart';
import 'package:property_management/core/widgets/show_message_to_login.dart';
import 'package:property_management/core1/api/end_points.dart';

class ReportSection extends StatelessWidget {
  const ReportSection({super.key, required this.content});
  final String content;
  @override
  Widget build(BuildContext context) {
    final token = CacheHelper.getString(key: ApiKey.accessToken);
    final isLoggedIn = token != null && token.isNotEmpty;
    return IconButton(
      icon: Icon(
        FontAwesomeIcons.ellipsisVertical,
        color: Colors.white,
        size: 25,
        shadows: [Shadow(color: darkGreen, blurRadius: 30)],
      ),
      onPressed: isLoggedIn
          ? () async {
              final RenderBox button = context.findRenderObject() as RenderBox;
              final RenderBox overlay =
                  Overlay.of(context).context.findRenderObject() as RenderBox;
              final Offset position = button.localToGlobal(
                Offset.zero,
                ancestor: overlay,
              );
              final Size buttonSize = button.size;
              await showMenu(
                context: context,
                position: RelativeRect.fromLTRB(
                  position.dx,
                  position.dy + buttonSize.height,
                  overlay.size.width - position.dx - buttonSize.width,
                  0,
                ),
                items: [
                  PopupMenuItem(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    height: 35,
                    child: Text('Report', style: Styles.styleMedium16),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => CustomConfirmDialog(
                          sizeIcon: 45,
                          showTextField: true,
                          title: 'Report',
                          content: content,
                          icon: FontAwesomeIcons.triangleExclamation,
                          onConfirm: () {},
                        ),
                      );
                    },
                  ),
                ],
                elevation: 10,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              );
            }
          : () => showMessageToLogin(context),
    );
  }
}
