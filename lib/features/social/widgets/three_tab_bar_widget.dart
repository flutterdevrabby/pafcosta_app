import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/text_font_style.dart';
import '../../../gen/colors.gen.dart';

class ThreeTabBarWidget extends StatefulWidget {
  const ThreeTabBarWidget({super.key});

  @override
  State<ThreeTabBarWidget> createState() => _ThreeTabBarWidgetState();
}

class _ThreeTabBarWidgetState extends State<ThreeTabBarWidget>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        // This triggers when the tab is tapped or changed
       // print('Selected tab index: ${_tabController.index}');
        // You can also call a callback or setState here
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Container(
            decoration: ShapeDecoration(
              color: AppColors.cFFFFFF,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.r),
              ),
            ),
            child: TabBar(
              controller: _tabController,
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              labelPadding: EdgeInsets.zero,
              // ✅ Color for selected tab
              labelColor: AppColors.c101820,

              // ✅ Color for unselected tab
              unselectedLabelColor: AppColors.c101820,

              // ✅ Style for selected tab
              labelStyle: TextFontStyle.textStyle16c101820NunitoW700,

              // ✅ Style for unselected tab
              unselectedLabelStyle: TextFontStyle.textStyle16c101820NunitoW400,

              // ✅ Selected Tab Indicator Background Color when any Tab is selected
              indicator: ShapeDecoration(
                color: AppColors.cF1C400,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.r),
                ),
              ),
              tabs: const [
                Tab(text: 'Tudo'),
                Tab(text: 'Empresa'),
                Tab(text: 'Tendências'),
              ],
            ),
          ),

          Expanded(
            child: TabBarView(
              children: [
                // Your tab views here
                Center(child: Text('Tudo')),
                Center(child: Text('Empresa')),
                Center(child: Text('Tendências')),

                //  SocialAllWidget()
                /*   StreamBuilder<GetSocialPostModel>(
                  stream: getSocailPostRxObj.getSocialPostRxStream,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return loadingIndicatorCircle();
                    } else if (snapshot.hasData) {
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: snapshot.data?.data?.length,
                        itemBuilder: (_, index) {
                          final dataItem = snapshot.data?.data?[index];

                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 20.h),
                            child: SocialAllWidget(
                              index: dataItem!.id!,
                              authorPhoto: dataItem.author?.avatar ?? '',
                              name: dataItem.author?.name ?? '',
                              desination: 'Colaborador',
                              time: dataItem.createdAt.toString(),
                              description: dataItem.content ?? '',
                              onboardImageList: dataItem.images ?? [],
                              likeCount: dataItem.likes!,
                              commentsCount: dataItem.commentsCount!,
                            ),
                          );
                        },
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ), */
              ],
            ),
          ),
        ],
      ),
    );
  }
}
