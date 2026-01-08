import 'package:flutter/material.dart';

class AppListTile extends StatelessWidget {
  const AppListTile({
    super.key,
    this.leading,
    this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.decoration,
    this.outerPadding,
  });

  final Widget? leading;
  final Widget? title;
  final Widget? subtitle;
  final Widget? trailing;
  final void Function()? onTap;
  final Decoration? decoration;
  final EdgeInsetsGeometry? outerPadding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: outerPadding,
      decoration: decoration,
      child: Theme(
        data: ThemeData(
          highlightColor: Colors.transparent,
          splashFactory: NoSplash.splashFactory,
          splashColor: Colors.transparent,
        ),
        child: ListTile(
          onTap: onTap,
          contentPadding: EdgeInsets.zero,
          dense: true,
          minLeadingWidth: 0,
          leading: leading,
          title: title,
          subtitle: subtitle,
          trailing: trailing,
        ),
      ),
    );
  }
}
