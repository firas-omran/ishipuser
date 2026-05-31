import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:marquee/marquee.dart';

import '../../res/app_colors.dart';
import '../../routes.dart';
import '../../widgets/appbar/simple_appbar.dart';
import '../../widgets/appbar/simple_appbar1.dart';
import 'controller.dart';

class DetailsInventoryPage extends StatelessWidget {
  final DetailsInventoryPageController detailsCarPageController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (detailsCarPageController.loading.value) {
        return CupertinoPageScaffold(
          child: Container(
            color: CupertinoColors.systemGrey6,
            child: Center(
              child: CupertinoActivityIndicator(
                color: AppColors.primaryColor,
                radius: 15.0.r,
              ),
            ),
          ),
        );
      } else {
        return CupertinoPageScaffold(
          backgroundColor: Colors.white,
          navigationBar: null,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SimpleAppBar1(
                    title:
                    '${detailsCarPageController.carData.year}, ${detailsCarPageController.carData.make}, ${detailsCarPageController.carData.model}'
                        .obs,
                    trailing: IconButton(
                      onPressed: () {
                        detailsCarPageController.shareCarDetails();
                      },
                      icon: Icon(
                        CupertinoIcons.share,
                        color: Colors.white,
                        size: 25.sp,
                      ),
                    )),
                _buildImageSlider(context),
                _buildCarDetails(),
              ],
            ),
          ),
        );
      }
    });
  }

  Widget _buildImageSlider(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            if (detailsCarPageController.carData.images.length != 0) ...[
              Container(
                height: 300.0.h,
                padding: EdgeInsets.symmetric(horizontal: 5.0.w, vertical: 5.h),
                child: Obx(() => Swiper(
                      itemBuilder: (BuildContext context, int index) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(10.0.r),
                          child: Image.network(
                              detailsCarPageController.reversedImages[index]
                                  ['url'],
                              fit: BoxFit.cover,
                              width: double.infinity, loadingBuilder:
                                  (BuildContext context, Widget child,
                                      ImageChunkEvent? loadingProgress) {
                            if (loadingProgress == null) {
                              return child;
                            } else {
                              return CircularProgressIndicator(
                                value: loadingProgress.expectedTotalBytes !=
                                        null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        (loadingProgress.expectedTotalBytes ??
                                            1)
                                    : null,
                              );
                            }
                          }),
                        );
                      },
                      itemCount: detailsCarPageController.carData.images.length,
                      controller: detailsCarPageController.swiperController,
                      index:
                          (detailsCarPageController.carData.images.length - 1) -
                              detailsCarPageController.currentImageIndex.value,
                      onIndexChanged: (index) {
                        detailsCarPageController.onImageChanged(index);
                      },
                      layout: SwiperLayout.STACK,
                      itemWidth: 350.w,
                      itemHeight: 300.0.h,
                      loop: false,
                    )),
              ),
              Positioned(
                top: 0,
                bottom: 0,
                left: 10.w,
                child: Obx(() => GestureDetector(
                      onTap: detailsCarPageController.isPreviousButtonEnabled()
                          ? detailsCarPageController.previousImage
                          : null,
                      child: Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color:
                              detailsCarPageController.isPreviousButtonEnabled()
                                  ? Colors.black.withOpacity(0.5)
                                  : Colors.grey.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          CupertinoIcons.chevron_left,
                          color: Colors.white,
                        ),
                      ),
                    )),
              ),
              Positioned(
                top: 0,
                bottom: 0,
                right: 10.w,
                child: Obx(() => GestureDetector(
                      onTap: detailsCarPageController.isNextButtonEnabled()
                          ? detailsCarPageController.nextImage
                          : null,
                      child: Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: detailsCarPageController.isNextButtonEnabled()
                              ? Colors.black.withOpacity(0.5)
                              : Colors.grey.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          CupertinoIcons.chevron_right,
                          color: Colors.white,
                        ),
                      ),
                    )),
              ),
            ] else ...[
              if (detailsCarPageController.carData.mainImage != null) ...[
                Container(
                  height: 300.0.h,
                  padding:
                      EdgeInsets.symmetric(horizontal: 5.0.w, vertical: 5.h),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10.0.r),
                    child: Image.network(
                        detailsCarPageController.carData.mainImage,
                        width: 400.w,
                        height: 300.h,
                        fit: BoxFit.cover, loadingBuilder:
                            (BuildContext context, Widget child,
                                ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) {
                        return child;
                      } else {
                        return CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                  (loadingProgress.expectedTotalBytes ?? 1)
                              : null,
                        );
                      }
                    }),
                  ),
                )
              ]
            ],
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.0.w, vertical: 5.0.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(CupertinoIcons.photo, color: Colors.grey),
                  SizedBox(width: 5.w),
                  detailsCarPageController.carData.images.length != 0
                      ? Obx(() => Text(
                            '${detailsCarPageController.currentImageIndex.value + 1}/${detailsCarPageController.carData.images.length}',
                            style: TextStyle(color: Colors.black),
                          ))
                      : Text(''),
                ],
              ),
              Row(
                children: [
                  Container(
                    width: 200.w,
                    padding:
                        EdgeInsets.symmetric(vertical: 8.h, horizontal: 10.w),
                    decoration: BoxDecoration(
                      color: detailsCarPageController.getStatusColor(
                        detailsCarPageController.carData.status!.value!
                            .toLowerCase(),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                            '${detailsCarPageController.carData.status!.value}',
                            style: TextStyle(
                                fontSize: 15.sp, color: Colors.black)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCarDetails() {
    return Padding(
      padding: EdgeInsets.only(right: 16.w, left: 16.w, top: 5.0.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(color: AppColors.primaryColor),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 50.h,
                    width: 250.w,
                    child: Marquee(
                      text:
                          '${detailsCarPageController.carData.year}, ${detailsCarPageController.carData.make}, ${detailsCarPageController.carData.model}',
                      style: TextStyle(
                          fontSize: 18.sp, fontWeight: FontWeight.bold),
                      blankSpace: 20.0.w,
                      velocity: 35.0,
                      pauseAfterRound: Duration(seconds: 2),
                      startPadding: 0.0.w,
                      accelerationDuration: Duration(seconds: 1),
                      accelerationCurve: Curves.linear,
                      decelerationDuration: Duration(milliseconds: 500),
                      decelerationCurve: Curves.easeOut,
                    ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${detailsCarPageController.carData.vin}',
                        style: TextStyle(
                            fontSize: 16.sp, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      Text(
                        '${detailsCarPageController.carData.color}',
                        style: TextStyle(
                            fontSize: 16.sp, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                children: [
                  Text(
                    'Key',
                    style:
                        TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  (detailsCarPageController.carData.keysNum == 1)
                      ? Icon(CupertinoIcons.checkmark_rectangle_fill,
                          color: Colors.blue)
                      : Icon(CupertinoIcons.xmark_rectangle_fill,
                          color: Colors.red),
                ],
              ),
              Column(
                children: [
                  Text(
                    'Title',
                    style:
                        TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  (detailsCarPageController.carData.title == 1)
                      ? Icon(CupertinoIcons.checkmark_rectangle_fill,
                          color: Colors.blue)
                      : Icon(CupertinoIcons.xmark_rectangle_fill,
                          color: Colors.red),
                ],
              ),
            ],
          ),
          SizedBox(
            height: 10.h,
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Lot',
                style: TextStyle(fontSize: 14.sp),
              ),
              Text(
                '${detailsCarPageController.carData.lotNum}',
                style: TextStyle(fontSize: 14.sp),
              ),
              Text(
                'POL',
                style: TextStyle(fontSize: 14.sp),
              ),
              Text(
                '${detailsCarPageController.carData.warehouse?.city}',
                style: TextStyle(fontSize: 14.sp),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          SizedBox(
            height: 10.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'BUYER',
                style: TextStyle(fontSize: 14.sp),
              ),
              Text(
                '${detailsCarPageController.carData.buyer}',
                style: TextStyle(fontSize: 14.sp),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          detailsCarPageController.carData.shipment != null
              ? ListView(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    _buildInfo('CONTAINER#',
                        detailsCarPageController.carData.shipment!.idRefNum),
                    _buildInfo(
                        'SHIPPING LINE:',
                        detailsCarPageController
                            .carData.shipment!.bookingNumber),
                    _buildInfo('PORT OF LOADING:',
                        '${detailsCarPageController.carData.shipment!.portOfOrigin}'),
                    _buildInfo('PORT OF DISCHARGE:',
                        '${detailsCarPageController.carData.shipment!.portOfDestination}'),
                    Divider(color: AppColors.primaryColor),
                    SizedBox(height: 10.h),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.r),
                              border:
                                  Border.all(color: Colors.black, width: 2.w),
                            ),
                            padding: EdgeInsets.symmetric(
                                horizontal: 5.w, vertical: 5.h),
                            child: Center(
                              child: Text(
                                'ETD: ${detailsCarPageController.carData.shipment?.departureDay?.year}:${detailsCarPageController.carData.shipment?.departureDay?.month.toString().padLeft(2, '0')}:${detailsCarPageController.carData.shipment?.departureDay?.day.toString().padLeft(2, '0')}',
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 20.h),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.r),
                              border:
                                  Border.all(color: Colors.black, width: 2.w),
                            ),
                            padding: EdgeInsets.symmetric(
                                horizontal: 5.w, vertical: 5.h),
                            child: Center(
                              child: Text(
                                'ETA: ${detailsCarPageController.carData.shipment?.arrivalDay?.year}:${detailsCarPageController.carData.shipment?.arrivalDay?.month.toString().padLeft(2, '0')}:${detailsCarPageController.carData.shipment?.arrivalDay?.day.toString().padLeft(2, '0')}',
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              : Center(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(color: Colors.black, width: 2.w),
                    ),
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                    child: Center(
                      child: Text(
                        'This Inventory is not shipment.',
                        style: TextStyle(
                          fontSize: 20.sp,
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
          SizedBox(height: 20.h),
          Container(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: Text(
                      'Activity Timeline',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Container(
                    height: 300.h,
                    width: double.infinity,
                    child: ListView.builder(
                      itemCount:
                          detailsCarPageController.carData.timeline?.length,
                      itemBuilder: (context, index) {
                        final item =
                            detailsCarPageController.carData.timeline?[index];
                        final iconName =
                            detailsCarPageController.extractIconName(item.icon);
                        final iconData =
                            detailsCarPageController.getIconData(iconName);
                        final backgroundColor =
                            detailsCarPageController.parseColor(item.color);

                        bool isRight = index.isEven;

                        return Padding(
                          padding: EdgeInsets.symmetric(
                              vertical: 4.h, horizontal: 16.w),
                          child: IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              textDirection: TextDirection.rtl,
                              children: [
                                Expanded(
                                  child: isRight
                                      ? Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.title,
                                              style: TextStyle(
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            if (item.message != null)
                                              Padding(
                                                padding:
                                                    EdgeInsets.only(top: 8.h),
                                                child: Text(
                                                  item.message!,
                                                  style: TextStyle(
                                                      fontSize: 14.sp),
                                                  maxLines: null,
                                                  overflow:
                                                      TextOverflow.visible,
                                                ),
                                              ),
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(top: 8.h),
                                              child: Text(
                                                item.createDate.toString(),
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ),
                                          ],
                                        )
                                      : SizedBox.shrink(),
                                ),
                                SizedBox(width: 8.w),
                                SizedBox(
                                  width: 40.w,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(8.w),
                                        decoration: BoxDecoration(
                                          color: backgroundColor,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          iconData,
                                          color: Colors.white,
                                          size: 20.w,
                                        ),
                                      ),
                                      if (index !=
                                          (detailsCarPageController.carData
                                                      .timeline?.length ??
                                                  0) -
                                              1)
                                        Container(
                                          width: 2.w,
                                          height: 40.h,
                                          color: backgroundColor,
                                        ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Expanded(
                                  child: !isRight
                                      ? Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.title,
                                              style: TextStyle(
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            if (item.message != null)
                                              Padding(
                                                padding:
                                                    EdgeInsets.only(top: 8.h),
                                                child: Text(
                                                  item.message!,
                                                  style: TextStyle(
                                                      fontSize: 14.sp),
                                                  maxLines: null,
                                                  overflow:
                                                      TextOverflow.visible,
                                                ),
                                              ),
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(top: 8.h),
                                              child: Text(
                                                item.createDate.toString(),
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ),
                                          ],
                                        )
                                      : SizedBox.shrink(),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  )
                ],
              ),
            ),
          ),
          SizedBox(height: 50.h),
        ],
      ),
    );
  }

  Widget _buildInfo(String label, String value) {
    return Column(
      children: [
        Divider(color: AppColors.primaryColor),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('$label',
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold)),
            Row(
              children: [
                Text('$value', style: TextStyle(fontSize: 14.sp)),
                SizedBox(
                  width: 5.w,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget TimelineTile({
    required String status,
    required String date,
    required bool isFirst,
    required bool isLast,
    required bool isActive,
    required int index,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                status,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                date,
                style: TextStyle(
                  fontSize: 12.sp,
                ),
              ),
              SizedBox(height: 20.h),
            ],
          ),
          Column(
            children: [
              if (!isFirst)
                Container(
                  width: 2.w,
                  height: 20.h,
                  color: isActive
                      ? CupertinoColors.activeBlue
                      : CupertinoColors.systemGrey,
                ),
              Container(
                width: 20.w,
                height: 20.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive
                      ? CupertinoColors.activeBlue
                      : CupertinoColors.systemGrey,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2.w,
                    color: isActive &&
                            index < detailsCarPageController.currentStep.value
                        ? CupertinoColors.activeBlue
                        : CupertinoColors.systemGrey,
                  ),
                ),
            ],
          ),
          SizedBox(width: 10.w),
        ],
      ),
    );
  }
}
