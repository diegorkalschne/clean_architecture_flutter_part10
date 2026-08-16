import 'package:flutter/material.dart';

class CsAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CsAppbar({
    required this.title,
    this.leading,
    this.actions,
    this.centerTitle = true,
    this.backgroundColor,
    super.key,
  });

  final String? title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool centerTitle;
  final Color? backgroundColor;

  @override
  Size get preferredSize => const Size.fromHeight(65);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      automaticallyImplyLeading: leading == null,
      leading: leading,
      title: title == null
          ? null
          : Text(
              title!,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
            ),
      centerTitle: centerTitle,
      actions: actions,
      elevation: 0,
      backgroundColor: backgroundColor ?? theme.colorScheme.primary,
      toolbarHeight: preferredSize.height,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(12)),
      ),
    );
  }
}
