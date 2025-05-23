part of '../home_page.dart';

class HomeNavBar extends StatelessWidget {
  final HomeController ctrl;
  const HomeNavBar({required this.ctrl, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final safeBottom = MediaQuery.of(context).padding.bottom;
    return Container(
      padding: EdgeInsets.only(bottom: safeBottom),
      color: AppColors.black,
      height: 60.h + safeBottom + 8.h,
      child: Obx(() {
        return Row(
          children: List.generate(ctrl.assets.length * 2 - 1, (i) {
            if (i.isOdd) {
              return Container(
                width: 1.w,
                height: 28.h,
                color: AppColors.white,
              );
            }
            final idx = i ~/ 2;
            final asset = ctrl.assets[idx];
            final selected = ctrl.currentIndex == idx;
            final icon = Image.asset(
              asset,
              width: 28.sp,
              height: 28.sp,
              color: Colors.white,
            );
            return Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () => ctrl.changePage(idx),
                child: Center(
                  child:
                      selected
                          ? ShaderMask(
                            shaderCallback:
                                (bounds) => LinearGradient(
                                  colors: [AppColors.green, AppColors.purple],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ).createShader(bounds),
                            blendMode: BlendMode.srcIn,
                            child: icon,
                          )
                          : icon,
                ),
              ),
            );
          }),
        );
      }),
    );
  }
}
