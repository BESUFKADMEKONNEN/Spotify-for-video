import 'package:flutter/material.dart';
import 'package:spotify/common/helpers/is_dark_mode.dart';

class BasicAppbar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final Widget? action;
  final Color? bgColor;
  final bool hideBack;
  const BasicAppbar({
    super.key,
    this.title,
    this.hideBack = false,
    this.action,
    this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      centerTitle: true,
      actions: [action ?? Container()],
      title: title,
      backgroundColor: bgColor ?? Colors.transparent,
      leading:
          hideBack
              ? null
              : IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color:
                        context.isDarkMode
                            ? Colors.white.withValues(alpha: .03)
                            : Colors.black.withValues(alpha: .04),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.arrow_back_ios, size: 17),
                ),
              ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
