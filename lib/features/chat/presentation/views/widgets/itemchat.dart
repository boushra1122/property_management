// features/chat/presentation/views/widgets/itemchat.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/constants.dart';
import 'package:property_management/core1/utils/styles.dart';
import 'package:property_management/features/chat/presentation/manager/cubit/chat_cubit.dart';
import 'package:property_management/features/chat/presentation/views/pagechatview.dart';

class Itemchat extends StatefulWidget {
  final int? chatId;
  final int chatDeletId; // ID المحادثة
  final String officeName;
  final String officeImage;
  final String lastMessage;
  final String updatedAt;
  final VoidCallback? onDelete; // دالة لإزالة العنصر من القائمة محليًا

  const Itemchat({
    super.key,
    this.chatId,
    required this.officeName,
    required this.officeImage,
    required this.lastMessage,
    required this.updatedAt,
    required this.chatDeletId,
    this.onDelete,
  });

  @override
  State<Itemchat> createState() => _ItemchatState();
}

class _ItemchatState extends State<Itemchat> {
  double _opacity = 1.0;
  bool _isDeleted = false;

  /// إظهار نافذة تأكيد الحذف
  void _showDeleteDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("تأكيد الحذف"),
        content: const Text("هل تود حذف هذه المحادثة؟"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("إلغاء"),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context); // إغلاق الديالوج
              final success = await _deleteFromServer(); // حذف من السيرفر أولًا
              if (!mounted) return; // تحقق أن الـ widget لا يزال موجود
              if (success) {
                _deleteWithAnimation(); // تنفيذ الانيميشن بعد التأكد من الحذف
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("فشل الحذف، حاول مرة أخرى")),
                );
              }
            },
            child: const Text("حذف", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  /// حذف العنصر من السيرفر عبر Cubit بدون إصدار حالة جديدة
  Future<bool> _deleteFromServer() async {
    try {
      final success =
          await context.read<ChatCubit>().deleteChat(widget.chatDeletId);
      return success;
    } catch (_) {
      return false;
    }
  }

  /// تنفيذ انيميشن الاختفاء وحذف العنصر محليًا
  void _deleteWithAnimation() {
    setState(() => _opacity = 0.0); // انيميشن الاختفاء
    Future.delayed(const Duration(milliseconds: 300), () {
      if (widget.onDelete != null) widget.onDelete!(); // إزالة العنصر من القائمة
      if (mounted) setState(() => _isDeleted = true); // حذف العنصر من الـ widget tree
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isDeleted) return const SizedBox.shrink(); // حذف فعلي

    return GestureDetector(
      onLongPress: _showDeleteDialog,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 300),
        opacity: _opacity,
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: ClipOval(
            child: Image.network(
              widget.officeImage,
              height: 65,
              width: 65,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stack) =>
                  const Icon(Icons.error, size: 40),
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return const SizedBox(
                  height: 65,
                  width: 65,
                  child:
                      Center(child: CircularProgressIndicator(strokeWidth: 2)),
                );
              },
            ),
          ),
          title: Text(
            widget.officeName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyleHelper.instance.title16.copyWith(
              color: appTheme.colorFF4D6A,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            widget.lastMessage,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyleHelper.instance.body12,
          ),
          trailing: Text(
            widget.updatedAt,
            style: const TextStyle(fontSize: 10, color: Colors.black54),
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Pagechatview(
                  chatId: widget.chatId,
                  immage: widget.officeImage,
                  officename: widget.officeName,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
