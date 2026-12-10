import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:ia04_sanchezadrian/api/api_service.dart';
import 'package:ia04_sanchezadrian/models/movie.dart';

class SearchController1 extends GetxController {
  TextEditingController searchController = TextEditingController();
  var searchText = ''.obs;
  var foundedMovies = <Movie>[].obs;
  var isLoading = false.obs;
  void setSearchText(text) => searchText.value = text;
  void search(String query) async {
    isLoading.value = true;
    foundedMovies.value = (await ApiService.getSearchedMovies(query)) ?? [];
    isLoading.value = false;
  }
}

