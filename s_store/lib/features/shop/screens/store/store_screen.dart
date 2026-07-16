import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:s_store/common/widgets/appbar/appbar.dart';
import 'package:s_store/common/widgets/appbar/tabbar.dart';
import 'package:s_store/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:s_store/common/widgets/layouts/grid_layout.dart';
import 'package:s_store/common/widgets/products/cart/cart_menue_icon.dart';
import 'package:s_store/common/widgets/texts/section_heading.dart';
import 'package:s_store/common/widgets/brands/brand_card.dart';
import 'package:s_store/features/shop/screens/brands/all_brands_screen.dart';
import 'package:s_store/features/shop/screens/store/widgets/tcategory_tab.dart';
import 'package:s_store/utils/constants/colors.dart';
import 'package:s_store/utils/constants/sizes.dart';
import 'package:s_store/utils/constants/text_strings.dart';
import 'package:s_store/utils/helpers/helper_functions.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    return DefaultTabController(
      length:5,
      child: Scaffold(
        appBar: TAppbar(
          showBackArrow: false,
          title: Text(
            TTexts.store,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          actions: [TCartCounterIcon()],
        ),
        body: NestedScrollView(
          
          headerSliverBuilder: (context, innerBoxScrollable) {
            return [
              SliverAppBar(
                automaticallyImplyLeading: false,
                pinned: true,
                floating: true,
                backgroundColor: isDark ? TColors.black : TColors.white,
                expandedHeight:420,
                flexibleSpace: FlexibleSpaceBar(

                  background: Padding(
                    padding: const EdgeInsets.all(TSizes.defaultSpace),
                        
                    child: SingleChildScrollView(
                      padding: EdgeInsets.only(bottom: 30),
                      child: Column(
                       
                        children: [
                          SizedBox(height: TSizes.spaceBtwItems),
                          TSearchContainer(
                            text: 'Search in store',
                            showBorder: true,
                            showBackground: false,
                            padding: EdgeInsets.zero,
                          ),
                          SizedBox(height: TSizes.spaceBtwSections),
                          
                          // featured brands
                          TSectionHeading(
                            title: 'Featured Brands',
                            onPressed: () {Get.to(()=>AllBrandsScreen());},
                            showActionButton: true,
                          ),
                          SizedBox(height: TSizes.spaceBtwItems / 1.5),
                         TGridLayout(
                          
                          itemCount:10, 
                          mainAxisExtent: 80,
                         itemBuilder:(context,index){
                          return TBrandCard();
                         })
                        ],
                      ),
                    ),
                  ),
                ),
      
                bottom:TTabBar(
                  tabs: [
                  Tab(child:Text('Sports'),),
                  Tab(child:Text('Furniture'),),
                  Tab(child:Text('Electronics'),),
                  Tab(child:Text('Cloths'),),
                  Tab(child:Text('Costmetics'),),
                ])
              ),
            ];
          },
          body:TabBarView(
            
            children:[
           TcategoryTab(),
           TcategoryTab(),
           TcategoryTab(),
           TcategoryTab(),
           TcategoryTab(),
           
          ]),
        ),
        resizeToAvoidBottomInset: false,
      ),
    );
  }
}
