import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../data/repositories/inventory_repository.dart';
import '../../res/app_colors.dart';
import '../../routes.dart';
import '../../widgets/appbar/simple_appbar.dart';
import '../../widgets/appbar/simple_appbar1.dart';
import '../inventory_details/controller.dart';
import '../inventory_details/index.dart';
import 'controller.dart';

class CarPage extends StatelessWidget {
  final CarPageController carPageController = Get.put(CarPageController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (carPageController.loading.value) {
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
          child: LayoutBuilder(builder: (context, constraints) {
            if (carPageController.inventoryResponse!.result!.length == 0) {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    Obx(() {
              return  SimpleAppBar1(
                        title:
                        'TOTAL INVENTORY (${carPageController.inventoryResponseLength.value})'
                            .obs,
                        leading: true,
                      );}
                    ),
                    _buildSearchBar(),
                    SizedBox(
                      height: 250.h,
                    ),
                    Container(
                        child: Center(
                            child: Text("Not Found inventory",
                                style: TextStyle(
                                    fontSize: 18.sp,
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.bold)))),
                  ],
                ),
              );
            } else {
              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Obx(() {
                return  SimpleAppBar1(
                      title:
                      'TOTAL INVENTORY (${carPageController.inventoryResponseLength.value})'
                          .obs,
                      leading: true,
                    );}
                  ),
                  _buildSearchBar(),
                  Expanded(
                    child: Obx(() {
                      return ListView.builder(
                        controller: carPageController.scrollController,
                        itemCount: carPageController
                                .inventoryResponse!.result!.length +
                            (carPageController.isLoadingMore.value ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index ==
                                  carPageController
                                      .inventoryResponse!.result!.length &&
                              carPageController.isLoadingMore.value) {
                            return Center(
                                child: CircularProgressIndicator(
                              color: AppColors.primaryColor,
                            ));
                          }
                          final car = carPageController
                              .inventoryResponse!.result[index];
                          return GestureDetector(
                            onTap: () {
                              Get.delete<DetailsInventoryPageController>();
                              Get.put(DetailsInventoryPageController(
                                  carId: car.id.toString()));
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => DetailsInventoryPage(),
                                ),
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              margin: EdgeInsets.symmetric(
                                  horizontal: 5.w, vertical: 5.h),
                              decoration: BoxDecoration(
                                color: CupertinoColors.white,
                                borderRadius: BorderRadius.circular(10.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 2.r,
                                    blurRadius: 5.r,
                                    offset: Offset(0, 3.h),
                                  ),
                                ],
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Column(
                                    children: [
                                      Container(
                                        child: car.mainImage!.isEmpty
                                            ? Icon(CupertinoIcons.car_detailed,
                                                color: AppColors.buttonColor,
                                                size: 90.sp)
                                            : ClipRRect(
                                                borderRadius: BorderRadius.only(
                                                    topLeft:
                                                        Radius.circular(10.r)),
                                                child: Image.network(
                                                  car.mainImage!,
                                                  width: 100.w,
                                                  height: 120.h,
                                                  fit: BoxFit.cover,
                                                  loadingBuilder:
                                                      (BuildContext context,
                                                          Widget child,
                                                          ImageChunkEvent?
                                                              loadingProgress) {
                                                    if (loadingProgress ==
                                                        null) {
                                                      return child;
                                                    } else {
                                                      return CircularProgressIndicator(
                                                        value: loadingProgress
                                                                    .expectedTotalBytes !=
                                                                null
                                                            ? loadingProgress
                                                                    .cumulativeBytesLoaded /
                                                                (loadingProgress
                                                                        .expectedTotalBytes ??
                                                                    1)
                                                            : null,
                                                      );
                                                    }
                                                  },
                                                  errorBuilder: (BuildContext
                                                          context,
                                                      Object error,
                                                      StackTrace? stackTrace) {
                                                    return Image.asset(
                                                      'assets/images/default_image.png',
                                                      width: 100.w,
                                                      height: 120.h,
                                                      fit: BoxFit.cover,
                                                    );
                                                  },
                                                ),
                                              ),
                                      ),
                                      Container(
                                        width: 100.w,
                                        padding: EdgeInsets.symmetric(
                                            vertical: 8.h, horizontal: 10.w),
                                        decoration: BoxDecoration(
                                          color: carPageController
                                              .getStatusColor(car.status!.value!
                                                  .toLowerCase()),
                                          borderRadius: BorderRadius.only(
                                              bottomLeft:
                                                  Radius.circular(10.r)),
                                        ),
                                        child: Column(
                                          children: [
                                            Text(
                                              '${car.status!.value}',
                                              textAlign: TextAlign.center,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                  fontSize: 13.sp,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black45),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 10.w),
                                  Expanded(
                                    flex: 2,
                                    child: Center(
                                      child: Container(
                                        height: 150.h,
                                        width: 180.w,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text(
                                                '${car.year}, ${car.make}, ${car.model}',
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                    fontSize: 18.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.black45)),
                                            SizedBox(height: 0.h),
                                            Text('${car.vin}',
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                    fontSize: 16.sp,
                                                    color: Colors.black45)),
                                            SizedBox(height: 0.h),
                                            Text('LOT: ${car.lotNum}',
                                                style: TextStyle(
                                                    fontSize: 16.sp,
                                                    color: Colors.black45)),
                                            SizedBox(height: 0.h),
                                            Text(
                                                'POL: ${car.portOfOriginId?.name}',
                                                style: TextStyle(
                                                    fontSize: 16.sp,
                                                    color: Colors.black45)),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Center(
                                      child: Container(
                                        height: 150.h,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            _buildInfoBox('Title:', car.title),
                                            SizedBox(height: 0.h),
                                            _buildInfoBox('Key: ', car.keysNum),
                                            SizedBox(height: 0.h),
                                            car.value != null
                                                ? Text('Value:\n ${car.value}',
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                        fontSize: 16.sp,
                                                        color: Colors.black45))
                                                : Container(),
                                            SizedBox(height: 0.h),
                                            Text(
                                                'Terminal: ${car.warehouse?.terminal}',
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                    fontSize: 16.sp,
                                                    color: Colors.black45)),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    }),
                  ),
                ],
              );
            }
          }),
        );
      }
    });
  }

  Widget _buildInfoBox(String label, int? value) {
    return Row(
      children: [
        Text('$label ',
            style: TextStyle(fontSize: 15.sp, color: Colors.black45)),
        Container(
          width: 30.w,
          height: 20.h,
          padding: EdgeInsets.all(0.w),
          decoration: BoxDecoration(
            color: value == 1 ? Colors.greenAccent : Colors.redAccent,
            borderRadius: BorderRadius.circular(5.0.r),
          ),
          child: Center(
            child: Text(
              value == 1 ? 'YES' : 'NO',
              style: TextStyle(color: CupertinoColors.white, fontSize: 14.sp),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 50.h,
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                decoration: BoxDecoration(
                  color: AppColors.greyColor,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: CupertinoTextField(
                  placeholder: "Search by Year, Make, Model, LOT ,VIN #, etc.",
                  controller: TextEditingController(
                      text: carPageController.searchQuery.value),
                  placeholderStyle:
                      TextStyle(color: Colors.black54, fontSize: 13.sp),
                  style: TextStyle(color: Colors.black, fontSize: 16.sp),
                  textInputAction: TextInputAction.search,
                  decoration: BoxDecoration(color: Colors.transparent),
                  onChanged: (query) {
                    carPageController.searchQuery.value = query;
                    carPageController.isSearch = false;
                  },
                  onSubmitted: (query) {
                    carPageController.searchQuery.value = query;
                    carPageController.isSearch = true;
                    carPageController.pageSearch = 0;
                    carPageController.page = 0;
                    if (query.isEmpty) carPageController.isSearch = false;
                    carPageController.fetchInventory();
                  },
                ),
              ),
            ),
            SizedBox(width: 10.w),
            IconButton(
              onPressed: () {
                carPageController.pageSearch = 0;
                carPageController.page = 0;
                if (carPageController.searchQuery.value.isEmpty)
                  carPageController.isSearch = false;
                else
                  carPageController.isSearch = true;
                carPageController.fetchInventory();
              },
              icon: Icon(
                CupertinoIcons.search,
                color: AppColors.blackColor,
                size: 25.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
