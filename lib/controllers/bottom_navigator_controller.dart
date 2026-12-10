import 'package:get/get.dart';
import 'package:ia04_sanchezadrian/screens/home_screen.dart';
import 'package:ia04_sanchezadrian/screens/search_screen.dart';
import 'package:ia04_sanchezadrian/screens/watch_list_screen.dart';

class BottomNavigatorController extends GetxController {
  var screens = [
    HomeScreen(),
    const SearchScreen(),
  const WatchList(),
  ];
  var index = 0.obs;
  void setIndex(indx) => index.value = indx;
}

