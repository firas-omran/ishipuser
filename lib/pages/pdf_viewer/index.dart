import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../res/app_colors.dart';
import '../../widgets/appbar/simple_appbar.dart';
import '../../widgets/appbar/simple_appbar1.dart';
import 'controller.dart';

class FileViewerPage extends StatelessWidget {
  final FileViewerPageController fileViewerController = Get.find();

  FileViewerPage({super.key});
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: null,
      child: Column(
        children: [
          SimpleAppBar1(
              title: 'PDF Viewer'.obs,
              trailing: Obx(() {
                return CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: fileViewerController.loading.value
                      ? null
                      : fileViewerController.downloadOrShareFile,
                  // تعطيل الزر أثناء التحميل
                  child: fileViewerController.loading.value
                      ? CupertinoActivityIndicator(
                    color: AppColors.primaryColor,
                  )
                      : Icon(
                    CupertinoIcons.share,
                    color: Colors.white,
                    size: 25.sp,
                  ),
                );
              })),
          Container(
            child: PDFView(
              filePath: fileViewerController.file?.path,
              enableSwipe: true,
              swipeHorizontal: false,
              autoSpacing: true,
              pageFling: true,
            ),
          ),
        ],
      ),
    );
  }
}
