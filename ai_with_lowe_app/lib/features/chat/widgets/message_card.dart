import 'dart:convert';

import 'package:ai_with_love_app/features/chat/model/message_item.dart';
import 'package:ai_with_love_app/features/chat/widgets/waiting_widget.dart';
import 'package:ai_with_love_app/theme/colors.dart';
import 'package:ai_with_love_app/theme/vis_theme_mode_enum.dart';
import 'package:flutter/material.dart';

// import 'package:flutter_text_sniffer/flutter_text_sniffer.dart' show TextSniffer;
import 'package:flutter_text_sniffer/sniffer_types.dart' show SnifferType;

// import 'package:vitals_arch/vitals_arch.dart';
// import 'package:vitals_core/vitals_core.dart';
import 'package:vitals_utils/vitals_utils.dart' show StandartExt, info;

class MessageCard extends StatelessWidget {
  const MessageCard({
    required this.message,
    this.themeMode = VisThemeMode.light,
    super.key,
  });

  final MessageListItemModel message;
  final VisThemeMode themeMode;

  @override
  Widget build(BuildContext context) => Align(
        alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
        child: Padding(
          padding: EdgeInsets.only(left: message.isUser ? 32 : 0, right: !message.isUser ? 32 : 0),
          child: Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            color: message.isUser
                ? AppColors.visionableCardBlue
                : AppColors.lightGray.withValues(alpha: themeMode == VisThemeMode.dark ? 0.15 : 1),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: IntrinsicWidth(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    switch (message) {
                      MessageWaiting() => const WaitingCallLabel(),
                      MessageItem(model: final data) => _jsonString(data.text)?.let(
                            (it) => RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: it['title'] as String,
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: message.isUser || themeMode == VisThemeMode.dark ? null : AppColors.black,
                                    ),
                                  ),
                                  const TextSpan(text: '\n\n'),
                                  TextSpan(
                                    text: it['answer'] as String,
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: message.isUser || themeMode == VisThemeMode.dark ? null : AppColors.black,
                                    ),
                                  ),
                                  const TextSpan(text: '\n\n'),
                                  TextSpan(
                                    text: it['time'] as String,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontStyle: FontStyle.italic,
                                      color: message.isUser || themeMode == VisThemeMode.dark ? null : AppColors.black,
                                    ),
                                  ),
                                  const TextSpan(text: '\n\n'),
                                  WidgetSpan(
                                    child: Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: AppColors.black.withAlpha((255.0 * 0.8).round()),
                                        border: Border.all(
                                          color: AppColors.abbeyGray,
                                        ),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text(
                                        data.text,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontStyle: FontStyle.normal,
                                          color: AppColors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (data.usage != null)
                                    TextSpan(
                                      text: '\n\n============================\n'
                                          'USAGE\n'
                                          '============================\n'
                                          'RequestTokens: ${data.usage?.requestTokens ?? '???'}\n'
                                          'ResponseTokens: ${data.usage?.responseTokens ?? '???'}\n'
                                          'TotalTokens: ${data.usage?.totalTokens ?? '???'}\n'
                                          'Time: ${_formatDuration(data.usage?.time)}',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color:
                                            message.isUser || themeMode == VisThemeMode.dark ? null : AppColors.black,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ) ??
                          Text(
                            '${data.text}'
                            '${data.usage == null ? '' : '\n============================\n'
                                'USAGE\n'
                                '============================\n'
                                'RequestTokens: ${data.usage?.requestTokens ?? '???'}\n'
                                'ResponseTokens: ${data.usage?.responseTokens ?? '???'}\n'
                                'TotalTokens: ${data.usage?.totalTokens ?? '???'}\n'
                                'Time: ${_formatDuration(data.usage?.time)}'}',
                            style: TextStyle(
                              fontSize: 20,
                              color: message.isUser || themeMode == VisThemeMode.dark ? null : AppColors.black,
                            ),
                            // linkStyle: message.isUser || themeMode == VisThemeMode.dark
                            //     ? const TextStyle(color: AppColors.white)
                            //     : null,
                          ),
                      //   TextSniffer(
                      //   text: '${data.text}${data.usage == null ? '' : '\n============================\n'
                      //       'USAGE\n'
                      //       '============================\n'
                      //       'RequestTokens: ${data.usage?.requestTokens ?? '???'}\n'
                      //       'ResponseTokens: ${data.usage?.responseTokens ?? '???'}\n'
                      //       'TotalTokens: ${data.usage?.totalTokens ?? '???'}\n'
                      //       'Time: ${_formatDuration(data.usage?.time)}'}',
                      //   textStyle: TextStyle(
                      //     fontSize: 20,
                      //     color: message.isUser || themeMode == VisThemeMode.dark ? null : AppColors.black,
                      //   ),
                      //   snifferTypes: [
                      //     FileSnifferType(
                      //       style: message.isUser || themeMode == VisThemeMode.dark
                      //           ? const TextStyle(color: AppColors.white)
                      //           : const TextStyle(color: AppColors.visionableCardBlue),
                      //     ),
                      //   ],
                      //   onTapMatch: (entry, match, type, index, error) {
                      //     info(match);
                      //     context
                      //         .read<LaunchService>()
                      //         .launch(Uri.parse(match.endsWith(')') ? match.substring(0, match.length - 1) : match));
                      //   },
                      //   // linkStyle: message.isUser || themeMode == VisThemeMode.dark
                      //   //     ? const TextStyle(color: AppColors.white)
                      //   //     : null,
                      // ),
                    },
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}

Map<String, dynamic>? _jsonString(String str) {
  try {
    return jsonDecode(str) as Map<String, dynamic>;
  } catch (_) {
    return null;
  }
}

String _formatDuration(Duration? d) {
  if (d == null) {
    return '???';
  }
  String twoDigits(int n) => n.toString().padLeft(2, '0');
  final hours = twoDigits(d.inHours);
  final minutes = twoDigits(d.inMinutes.remainder(60));
  final seconds = twoDigits(d.inSeconds.remainder(60));

  return '$hours:$minutes:$seconds';
}

class FileSnifferType extends SnifferType {
  FileSnifferType({TextStyle? style, RegExp? pattern})
      : super(
          style: style ?? const TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
          pattern: pattern ??
              RegExp(
                r'([a-zA-Z]:\\(?:[^<>:"/\\|?*\n]+\\)*[^<>:"/\\|?*\n]+)|(?:\/(?:[^ <>:"|?*\n]+\/)*[^ <>:"|?*\n]+)',
              ),
        );

  @override
  String toString() => 'file';
}
