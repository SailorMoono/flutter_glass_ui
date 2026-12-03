import 'package:flutter/cupertino.dart';
import 'package:glass_ui_kit/glass_ui_kit.dart';

import '../models/contact.dart';
import 'contact_avatar.dart';

Future<String?> showContactDetailsSheet({
  required BuildContext context,
  required Contact contact,
  required VoidCallback onToggleFavorite,
}) {
  return showGlassDetailSheet<String>(
    context: context,
    title: '联系人详情',
    builder: (sheetContext) => StatefulBuilder(
      builder: (context, updateSheet) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ContactAvatar(contact: contact, radius: 32),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contact.name,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF242D48),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      contact.company,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF596780),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0x66FFFFFF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '手机号码',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF596780),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  contact.phone,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  '电子邮箱',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF596780),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  contact.email,
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: GlassActionButton(
                  label: '拨打电话',
                  icon: CupertinoIcons.phone,
                  onTap: () => Navigator.pop(sheetContext, 'call'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GlassActionButton(
                  label: '发送消息',
                  icon: CupertinoIcons.chat_bubble,
                  onTap: () => Navigator.pop(sheetContext, 'message'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          GlassActionButton(
            label: contact.isFavorite ? '取消收藏' : '收藏联系人',
            icon: contact.isFavorite
                ? CupertinoIcons.star_fill
                : CupertinoIcons.star,
            onTap: () {
              onToggleFavorite();
              updateSheet(() {});
            },
          ),
        ],
      ),
    ),
  );
}
