
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:s_store/common/widgets/image_text_widget/vertical_image_text.dart';
import 'package:s_store/features/shop/screens/sub_category/sub_category_screen.dart';
import 'package:s_store/utils/constants/images_strings.dart';
import 'package:s_store/utils/constants/sizes.dart';

class THomeCategories extends StatelessWidget {
  const THomeCategories({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.only(left: TSizes.spaceBtwItems),
        itemCount: 6,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return TVerticalImageText(text:'Shoes',image:TImages.clothIcon,onTap: (){Get.to(()=>const SubCategoryScreen());},);
        },
      ),
    );
  }
}
