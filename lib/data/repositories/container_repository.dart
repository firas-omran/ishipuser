import 'package:get/get.dart';

import '../../api/api_admin.dart';
import '../../api/error_handler.dart';
import '../models/container/add_image_to_container_resp.dart';
import '../models/container/container_details_resp.dart';
import '../models/container/container_resp.dart';
import '../models/container/delete_image_resp.dart';

ContainerRepository containerRepository = Get.find();

class ContainerRepository extends GetxService {
  ContainerRepository();

  Future<ContainerResp?> getContainer(token) async {
    final String path = 'container/index';
    ContainerResp? containerResp;
    try {
      containerResp = await apiAdmin.invokeApi<ContainerResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return containerResp;
  }

  Future<ContainerDetailsResp?> detailsContainer({
    required token,
    required int containerId,
  }) async {
    final String path = '/container/details?search=$containerId';
    ContainerDetailsResp? containerDetailsResponse;
    try {
      containerDetailsResponse = await apiAdmin.invokeApi<ContainerDetailsResp>(
        path,
        requestType: HttpRequestType.get,
        body: {
          'id': containerId,
        },
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return containerDetailsResponse;
  }

  Future<AddImageToContainerResp?> addImageToContainer({
    required token,
    required int id_container,
    required int is_private,
    required String image_file,
  }) async {
    final String path = 'container/add-image';
    AddImageToContainerResp? addImageToContainerResponse;
    try {
      addImageToContainerResponse =
          await apiAdmin.invokeApi<AddImageToContainerResp>(
        path,
        requestType: HttpRequestType.post,
        body: {
          'id': id_container,
          //'id':8129,
          'is_private': is_private,
          //'is_private':0,
          'file': "123image_file",
        },
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return addImageToContainerResponse;
  }

  Future<ContainerResp?> searchContainer(token, querySearch) async {
    final String path = 'container/index?search=$querySearch';
    ContainerResp? containerResp;
    try {
      containerResp = await apiAdmin.invokeApi<ContainerResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return containerResp;
  }

  Future<ContainerResp?> searchDispatchedContainer(token, querySearch) async {
    final String path = 'container/index?search=$querySearch&status=-3';
    ContainerResp? containerResp;
    try {
      containerResp = await apiAdmin.invokeApi<ContainerResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return containerResp;
  }

  Future<ContainerResp?> searchDraftContainer(token, querySearch) async {
    final String path = 'container/index?search=$querySearch&status=3';
    ContainerResp? containerResp;
    try {
      containerResp = await apiAdmin.invokeApi<ContainerResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return containerResp;
  }

  Future<ContainerResp?> searchPreparedLoadingsContainer(
      token, querySearch) async {
    final String path = 'container/index?search=$querySearch&status=-2';
    ContainerResp? containerResp;
    try {
      containerResp = await apiAdmin.invokeApi<ContainerResp>(
        path,
        requestType: HttpRequestType.get,
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return containerResp;
  }

  Future<DeleteImageContainerResp?> deleteImageFromContainer({
    required token,
    required int id,
  }) async {
    final String path = '/container/delete-image';
    DeleteImageContainerResp? deleteImageContainerResponse;
    try {
      deleteImageContainerResponse =
          await apiAdmin.invokeApi<DeleteImageContainerResp>(
        path,
        requestType: HttpRequestType.post,
        body: {
          'id': id,
        },
        headers: {
          'Content-Type': 'application/json',
          'bearerAuth': token,
        },
      );
    } catch (e, s) {
      throw ErrorHandler(exception: e, stackTrace: s).rethrowError();
    }
    return deleteImageContainerResponse;
  }
}
