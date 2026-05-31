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

class DetailsInvoicePage extends StatelessWidget {
  final DetailsInvoicePageController detailsInvoicePageController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (detailsInvoicePageController.loading.value) {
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
          navigationBar:null,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SimpleAppBar1(
                  title:
                  'Invoice #${detailsInvoicePageController.invoiceData.id}'.obs,
                ),
                _buildCarDetails(),
              ],
            ),
          ),
        );
      }
    });
  }

  Widget _buildCarDetails() {
    return Padding(
      padding: EdgeInsets.only(right: 16.w, left: 16.w, top: 5.0.h),
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Invoice Details Section
            Center(
              child: Text(
                'Invoice Details',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 8.h),
            _buildRow(
                'ID:',
                detailsInvoicePageController.invoiceData.id?.toString() ??
                    'N/A'),
            SizedBox(height: 5.h),
            _buildRow(
                'Due Date:',
                detailsInvoicePageController.invoiceData.dueDate?.toString() ??
                    'N/A'),
            SizedBox(height: 5.h),
            _buildRow(
                'Invoice Date:',
                detailsInvoicePageController.invoiceData.invoiceDate
                        ?.toString() ??
                    'N/A'),
            SizedBox(height: 5.h),
            _buildRow(
                'Bill To:',
                detailsInvoicePageController.invoiceData.billTo?.toString() ??
                    'N/A'),
            SizedBox(height: 5.h),
            _buildRow(
                'Total:',
                detailsInvoicePageController.invoiceData.total?.toString() ??
                    'N/A'),
            SizedBox(height: 5.h),
            _buildRow(
                'Balance:',
                detailsInvoicePageController.invoiceData.balance?.toString() ??
                    'N/A'),
            SizedBox(height: 10.h),
            Divider(thickness: 1.h),

            // Shipment Section
            Center(
              child: Text(
                'Shipment',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 8.h),
            _buildRow(
                'ID:',
                detailsInvoicePageController.invoiceData.shipment?.id
                        ?.toString() ??
                    'N/A'),
            SizedBox(height: 5.h),
            _buildRow(
                'Reference Number:',
                detailsInvoicePageController.invoiceData.shipment?.idRefNum
                        ?.toString() ??
                    'N/A'),
            SizedBox(height: 5.h),
            _buildRow(
                'Booking:',
                detailsInvoicePageController.invoiceData.shipment?.booking
                        ?.toString() ??
                    'N/A'),
            SizedBox(height: 5.h),
            _buildRow(
                'Number:',
                detailsInvoicePageController.invoiceData.shipment?.number
                        ?.toString() ??
                    'N/A'),
            SizedBox(height: 5.h),
            _buildRow(
                'Seal Number:',
                detailsInvoicePageController.invoiceData.shipment?.sealNum
                        ?.toString() ??
                    'N/A'),
            SizedBox(height: 10.h),
            Divider(thickness: 1.h),

            // Cargo Description Section
            Center(
              child: Text(
                'Cargo Description',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 8.h),
            _buildRow(
                'ID:',
                detailsInvoicePageController.invoiceData.cargoDescription?.id
                        ?.toString() ??
                    'N/A'),
            SizedBox(height: 5.h),
            _buildRow(
                'Consolidation:',
                detailsInvoicePageController
                        .invoiceData.cargoDescription?.consolidation
                        ?.toString() ??
                    'N/A'),
            SizedBox(height: 5.h),
            _buildRow(
                'User:',
                detailsInvoicePageController.invoiceData.cargoDescription?.user
                        ?.toString() ??
                    'N/A'),
            SizedBox(height: 10.h),
            Text(
              'Shipment Inventories',
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8.h),
            if (detailsInvoicePageController
                        .invoiceData.cargoDescription?.shipmentInventories !=
                    null &&
                detailsInvoicePageController.invoiceData.cargoDescription
                        ?.shipmentInventories.length !=
                    0)
              Table(
                border: TableBorder.all(color: Colors.grey.shade300),
                columnWidths: {
                  0: FlexColumnWidth(1),
                  1: FlexColumnWidth(2),
                  2: FlexColumnWidth(1),
                  3: FlexColumnWidth(1),
                  4: FlexColumnWidth(2),
                },
                children: [
                  TableRow(
                    decoration: BoxDecoration(color: Colors.grey.shade100),
                    children: [
                      _buildTableCell('ID', isHeader: true),
                      _buildTableCell('VIN', isHeader: true),
                      _buildTableCell('Code', isHeader: true),
                      _buildTableCell('Year', isHeader: true),
                      _buildTableCell('Make & Model', isHeader: true),
                    ],
                  ),
                  ...detailsInvoicePageController
                      .invoiceData.cargoDescription?.shipmentInventories
                      .map((inventory) {
                    return TableRow(
                      children: [
                        _buildTableCell(inventory.id?.toString() ?? 'N/A'),
                        _buildTableCell(inventory.vin?.toString() ?? 'N/A'),
                        _buildTableCell(inventory.code?.toString() ?? 'N/A'),
                        _buildTableCell(inventory.year?.toString() ?? 'N/A'),
                        _buildTableCell(
                            '${inventory.make?.toString() ?? 'N/A'} ${inventory.model?.toString() ?? ''}'),
                      ],
                    );
                  }).toList(),
                ],
              )
            else
              Text('No inventories available',
                  style: TextStyle(fontSize: 14.sp)),
            SizedBox(height: 10.h),
            Divider(thickness: 1.h),

            // Account Section
            Center(
              child: Text(
                'Account',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 8.h),
            _buildRow(
                'ID:',
                detailsInvoicePageController.invoiceData.account.id
                        ?.toString() ??
                    'N/A'),
            SizedBox(height: 5.h),
            _buildRow(
                'Value:',
                detailsInvoicePageController.invoiceData.account.value
                        ?.toString() ??
                    'N/A'),
            SizedBox(height: 5.h),
            _buildRow(
                'Color:',
                detailsInvoicePageController
                            .invoiceData.account.color.isEmpty ??
                        true
                    ? 'N/A'
                    : detailsInvoicePageController
                        .invoiceData.shipmentInventories.account.color),
            SizedBox(height: 10.h),
            Divider(thickness: 1.h),

            // Status Section
            Center(
              child: Text(
                'Status',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 8.h),
            _buildRow(
                'ID:',
                detailsInvoicePageController.invoiceData.status.id
                        ?.toString() ??
                    'N/A'),
            SizedBox(height: 5.h),
            _buildRow(
                'Value:',
                detailsInvoicePageController.invoiceData.status.value
                        ?.toString() ??
                    'N/A'),
            SizedBox(height: 5.h),
            _buildRow(
                'Color:',
                detailsInvoicePageController.invoiceData.status.color
                            .toString()
                            .isEmpty ??
                        true
                    ? 'N/A'
                    : detailsInvoicePageController
                        .invoiceData.shipmentInventories.status.color
                        .toString()),
            SizedBox(height: 10.h),
            Divider(thickness: 1.h),

            // Quotations Section
            Center(
              child: Text(
                'Quotations',
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 8.h),
            if (detailsInvoicePageController.invoiceData.quotations.isNotEmpty)
              Column(
                children: detailsInvoicePageController.invoiceData.quotations
                    .asMap()
                    .entries
                    .map<Widget>((entry) {
                  final index = entry.key;
                  final quotation = entry.value; // Type is Quotation
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quotation ${index + 1}',
                        style: TextStyle(
                            fontSize: 16.sp, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 5.h),
                      _buildRow('Quotation ID:',
                          quotation.quotationId?.toString() ?? 'N/A'),
                      SizedBox(height: 5.h),
                      _buildRow('Rate Number:',
                          quotation.rateNum?.toString() ?? 'N/A'),
                      SizedBox(height: 5.h),
                      _buildRow('Description:',
                          quotation.description?.toString() ?? 'N/A'),
                      SizedBox(height: 5.h),
                      _buildRow(
                          'Amount:', quotation.amount?.toString() ?? 'N/A'),
                      if (index <
                          detailsInvoicePageController
                                  .invoiceData.quotations.length -
                              1)
                        SizedBox(height: 8.h),
                    ],
                  );
                }).toList(),
              )
            else
              Text('No quotations available',
                  style: TextStyle(fontSize: 14.sp)),
            SizedBox(height: 10.h),
            Divider(thickness: 1.h),
          ],
        ),
      ),
    );
  }

  // Helper method to build a key-value row
  Widget _buildRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(fontSize: 14.sp),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }

// Helper method to build a table cell
  Widget _buildTableCell(String text, {bool isHeader = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 4.w),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12.sp,
          fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
