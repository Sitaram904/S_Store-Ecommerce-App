import 'package:flutter/material.dart';
import 'package:s_store/utils/constants/colors.dart';

class TSettingsMenuTile extends StatelessWidget {
  const TSettingsMenuTile({super.key, required this.icon, required this.title, required this.subTitle, this.trailling, this.onTap,});
   final IconData  icon;
   final String  title;
   final String  subTitle;
   final Widget?  trailling;
   final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data:Theme.of(context).copyWith(splashFactory:NoSplash.splashFactory,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent
      ),
      child: ListTile(
    
      
        focusColor: Colors.transparent ,
        
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10)
        ),
        onTap: onTap,
        
        minVerticalPadding:10,
        contentPadding:EdgeInsets.zero,
        leading: Icon(icon, size: 28, color: TColors.primary),
        title: Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium
        ),
        subtitle: Text(
         subTitle,
          style: Theme.of(
            context,
          ).textTheme.labelMedium
        ),
        trailing:trailling
      ),
    );
  }
}
