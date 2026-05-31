import 'dart:async';
import 'dart:io';
import 'dart:ui';
import 'package:dio/dio.dart' as dio; // Add dio dependency
import 'package:flutter/cupertino.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ishipuserapp/sercives/notification_service.dart';

import 'api/api_admin.dart';
import 'controllers/app_configuration.dart';
import 'controllers/app_controller.dart';
import 'controllers/app_storage.dart';
import 'data/models/inventory/add_image_to_inventory_resp.dart';
import 'data/repositories/container_repository.dart';
import 'data/repositories/inventory_repository.dart';

class ProgressStream {
  final Stream<List<int>> _stream;
  final int totalBytes;
  final void Function(int bytesSent, int totalBytes)? onProgress;

  int bytesSent = 0;

  ProgressStream(this._stream, this.totalBytes, {this.onProgress});

  Stream<List<int>> get stream => _stream.map((chunk) {
        bytesSent += chunk.length;
        onProgress?.call(bytesSent, totalBytes);
        return chunk;
      });
}

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

InventoryRepository inventoryRepository = Get.put(InventoryRepository());
ContainerRepository containerRepository = Get.put(ContainerRepository());

AppController appController = Get.put(AppController());
String baseURL = AppConfigurations.BaseUrl;

Future<void> initializeService() async {
  try {
    NotificationService.askForNotificationPermission();
    final service = FlutterBackgroundService();

    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'inventory_channel',
      'Inventory Service',
      description: 'Notifications for inventory operations',
      importance: Importance.low,
    );

    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();

    if (Platform.isIOS || Platform.isAndroid) {
      await flutterLocalNotificationsPlugin.initialize(
        const InitializationSettings(
          iOS: DarwinInitializationSettings(),
          android: AndroidInitializationSettings('ic_bg_service_small'),
        ),
      );
    }

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    await service.configure(
      androidConfiguration: AndroidConfiguration(
        onStart: onStart,
        autoStart: false,
        isForegroundMode: true,
        notificationChannelId: 'inventory_channel',
        initialNotificationTitle: 'Inventory Service',
        initialNotificationContent: 'Processing',
        foregroundServiceNotificationId: 888,
      ),
      iosConfiguration: IosConfiguration(
        autoStart: false,
        onForeground: onStart,
        onBackground: onIosBackground,
      ),
    );

    await service.startService();
  } catch (e) {
    rethrow;
  }
}

@pragma('vm:entry-point')
Future<bool> onIosBackground(ServiceInstance service) async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  return true;
}

@pragma('vm:entry-point')
void onStart(ServiceInstance service) async {
  // Only available for flutter 3.0.0 and later
  DartPluginRegistrant.ensureInitialized();
  ApiAdmin apiAdmin = Get.put(ApiAdmin());

  AppStorage appStorage = Get.put(AppStorage());
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  // Listen for the event sent to the background service
  service.on('add_inventory_with_images').listen((event) async {
    if (event == null) {
      service.stopSelf();
      return;
    }
    try {
      final List<String> imagePaths = List<String>.from(event!['imagePaths']);
      final token = event!['token'];
      final user_id = event!['user_id'];
      final warehouse_id = event!['warehouse_id'];
      final vin = event!['vin'];
      final year = event!['year'];
      final make = event!['make'];
      final model = event!['model'];
      final color = event!['color'];
      final type = event!['type'];
      final keys_included = event!['keys_included'];
      final engine_type = event!['engine_type'];
      final notes = event!['notes'];
      final status = event!['status'];
      final title = event!['title'];
      final self_propelled = event!['self_propelled'];

      if (token == null || imagePaths.isEmpty) {
        NotificationService().showUploadFailedNotification(
          AppController.idNotification,
          flutterLocalNotificationsPlugin,
        );
        service.stopSelf();
        return;
      }

      List<File> compressedImages = [];

      for (var imagePath in imagePaths) {
        final compressedImage =
            await _compressImage(imagePath, flutterLocalNotificationsPlugin);
        if (compressedImage != null) {
          compressedImages.add(compressedImage);
        }
      }

      if (compressedImages.isEmpty) {
        NotificationService().showUploadFailedNotification(
          AppController.idNotification,
          flutterLocalNotificationsPlugin,
        );
        service.stopSelf();
        return;
      }
      // If we have any compressed images, upload them
      if (compressedImages.isNotEmpty) {
        await createCar(
          service,
          compressedImages,
          flutterLocalNotificationsPlugin,
          token,
          user_id.toString(),
          warehouse_id.toString(),
          vin.toString(),
          year.toString(),
          make.toString(),
          model.toString(),
          color.toString(),
          type.toString(),
          keys_included.toString(),
          engine_type.toString(),
          notes.toString(),
          status.toString(),
          title.toString(),
          self_propelled.toString(),
        );
      }
      service.invoke('update', {
        'status': 'Success',
        'timestamp': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      NotificationService().showUploadFailedNotification(
        AppController.idNotification,
        flutterLocalNotificationsPlugin,
      );
      service.invoke('update', {
        'status': 'Failed',
        'timestamp': DateTime.now().toIso8601String(),
      });
    } finally {
      service.stopSelf();
    }
  });
}

Future<File?> _compressImage(String imagePath,
    FlutterLocalNotificationsPlugin notificationsPlugin) async {
  try {
    final imageFile = File(imagePath);
    if (!await imageFile.exists()) {
      return null;
    }

    final fileSizeInBytes = await imageFile.length();
    const targetSizeInBytes = 1 * 1024 * 1024; // 1MB target size
    int quality = 90;
    const step = 10;

    final tempPath =
        '${imageFile.absolute.path}_${DateTime.now().millisecondsSinceEpoch}_compressed.jpg';
    File? compressedFile;

    while (true) {
      compressedFile = await FlutterImageCompress.compressAndGetFile(
        imageFile.absolute.path,
        tempPath,
        quality: quality,
      );

      if (compressedFile == null) {
        return null;
      }
      int fileSize = await compressedFile.length();
      if (fileSize <= targetSizeInBytes) break;

      quality -= step;
      await compressedFile.delete();
    }

    return compressedFile;
  } catch (e) {
    return null;
  }
}

Future<void> createCar(
  ServiceInstance service,
  List<File> compressedImages,
  FlutterLocalNotificationsPlugin notificationsPlugin,
  String token,
  String user_id,
  String warehouse_id,
  String vin,
  String year,
  String make,
  String model,
  String color,
  String type,
  String keys_included,
  String engine_type,
  String notes,
  String status,
  String title,
  String self_propelled,
) async {
  try {
    final dioClient = dio.Dio();

    final formData = dio.FormData.fromMap({
      'user_id': user_id,
      'warehouse_id': warehouse_id,
      'vin': vin,
      'year': year,
      'make': make,
      'model': model,
      'color': color,
      'keys_included': keys_included,
      'title': title,
      'self_propelled': self_propelled,
      'status': status,
      'engine_type': engine_type,
      'notes': notes,
      'type': type,
    });
    for (var image in compressedImages) {
      formData.files.add(MapEntry(
        'images[]',
        await dio.MultipartFile.fromFile(
          image.path,
          filename: image.path.split('/').last,
        ),
      ));
    }

    final response = await dioClient.post(
      baseURL + 'inventory/create',
      data: formData,
      options: dio.Options(headers: {
        'Authorization': token,
      }),
      onSendProgress: (sent, total) {
        final progress = (sent / total) * 100;
        NotificationService().showUploadProgressNotification(
          AppController.idNotification,
          notificationsPlugin,
          progress.toInt(),
        );
      },
    );
    if (response.statusCode == 200) {
      NotificationService().showUploadCompleteNotification(
        AppController.idNotification,
        notificationsPlugin,
      );
    } else {
      NotificationService().showUploadFailedNotification(
        AppController.idNotification,
        notificationsPlugin,
      );
    }
  } catch (e) {
    NotificationService().showUploadFailedNotification(
      AppController.idNotification,
      notificationsPlugin,
    );
  } finally {
    AppController.idNotification++;
  }
}
/*
Future<void> createCar(
ServiceInstance service,
  List<File> compressedImages,
  FlutterLocalNotificationsPlugin notificationsPlugin,
  String token,
  String user_id,
  String warehouse_id,
  String vin,
  String year,
  String make,
  String model,
  String color,
  String type,
  String keys_included,
  String engine_type,
  String notes,
  String status,
  String title,
  String self_propelled,
) async {
  print("kkkkkkktttt1");
  if (Platform.isIOS) {
    // iOS-specific upload using dio
    try {
      dio.Dio dio1 =  dio.Dio();
      dio.FormData formData =  dio.FormData.fromMap({
        'user_id': user_id,
        'warehouse_id': warehouse_id,
        'vin': vin,
        'year': year,
        'make': make,
        'model': model,
        'color': color,
        'keys_included': keys_included,
        'title': title,
        'self_propelled': self_propelled,
        'status': status,
        'engine_type': engine_type,
        'notes': notes,
      });
      for (var image in compressedImages) {
        formData.files.add(MapEntry(
          'images[]',
          await dio.MultipartFile.fromFile(image.path, filename: image.path.split('/').last),
        ));
      }
      var response = await dio1.post(
        '$baseURL/inventory/create',
        data: formData,
        options: dio.Options(headers: {'Authorization': 'Bearer $token'}),
        onSendProgress: (sent, total) {
          double progress = (sent / total) * 100;
          NotificationService().showUploadProgressNotification(
            AppController.idNotification,
            notificationsPlugin,
            progress.toInt(),
          );
        },
      );
      if (response.statusCode == 200) {
        NotificationService().showUploadCompleteNotification(
          AppController.idNotification,
          notificationsPlugin,
        );
      } else {
        NotificationService().showUploadFailedNotification(
          AppController.idNotification,
          notificationsPlugin,
        );
      }
    } catch (e) {
      NotificationService().showUploadFailedNotification(
        AppController.idNotification,
        notificationsPlugin,
      );
    } finally {
      AppController.idNotification++;
    }
  }

  else
    {
      var request = http.MultipartRequest(
          'POST', Uri.parse('$baseURL${'inventory/create'}'));
      request.fields['user_id'] = user_id.toString();
      request.fields['warehouse_id'] = warehouse_id.toString();
      request.fields['vin'] = vin.toString();
      request.fields['year'] = year.toString();
      request.fields['make'] = make.toString();
      request.fields['model'] = model.toString();
      request.fields['color'] = color.toString();
      request.fields['keys_included'] = keys_included.toString();
      request.fields['title'] = title.toString();
      request.fields['self_propelled'] = self_propelled.toString();
      request.fields['status'] = status.toString();
      request.fields['engine_type'] = engine_type.toString();
      request.fields['notes'] = notes.toString();

      request.headers.addAll({
        'Content-Type': 'application/x-www-form-urlencoded',
        'Authorization': token,
      });

      for (var compressedImage in compressedImages) {
        var fileLength = await compressedImage.length();
        var byteStream = ProgressStream(compressedImage.openRead(), fileLength, onProgress: (bytesSent, totalBytes) {
          double progress = (bytesSent / totalBytes) * 100;
          NotificationService().showUploadProgressNotification(
            AppController.idNotification,
            notificationsPlugin,
            progress.toInt(),
          );
        });
        request.files.add(http.MultipartFile(
          'images[]',
          byteStream.stream,
          fileLength,
          filename: compressedImage.path.split('/').last,
        ));
      }

      try {
        var streamedResponse = await request.send();
        var response = await http.Response.fromStream(streamedResponse);

        if (response.statusCode == 200) {
          NotificationService().showUploadCompleteNotification(
            AppController.idNotification,
            notificationsPlugin,
          );
          print("ffff55555555555");
          print(response.body);
        } else {
          NotificationService().showUploadFailedNotification(
            AppController.idNotification,
            notificationsPlugin,
          );
        }
      } catch (e) {
        NotificationService().showUploadFailedNotification(
          AppController.idNotification,
          notificationsPlugin,
        );
      } finally {
        AppController.idNotification++;
      }
    }


}
*/
