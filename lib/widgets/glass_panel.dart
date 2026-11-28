import 'dart:ui';
import 'package:flutter/material.dart';

class GlassPanel extends StatelessWidget {
  const GlassPanel({super.key,required this.child,this.padding=const EdgeInsets.all(18),this.margin});
  final Widget child; final EdgeInsets padding; final EdgeInsets? margin;
  @override Widget build(BuildContext context) {
    final border = Theme.of(context).colorScheme.outline.withValues(alpha:.22);
    return Container(margin:margin,decoration:BoxDecoration(borderRadius:BorderRadius.circular(22),boxShadow:[BoxShadow(color:Colors.black.withValues(alpha:.10),blurRadius:22,offset:const Offset(0,10))]),child:ClipRRect(borderRadius:BorderRadius.circular(22),child:BackdropFilter(filter:ImageFilter.blur(sigmaX:16,sigmaY:16),child:Container(padding:padding,decoration:BoxDecoration(color:Theme.of(context).colorScheme.surface.withValues(alpha:.66),border:Border.all(color:border),borderRadius:BorderRadius.circular(22)),child:child))));
  }
}
