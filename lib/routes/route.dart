import 'package:practice1/bottomNavigation/category_view.dart';
import 'package:practice1/bottomNavigation/favorite_view.dart';
import 'package:practice1/bottomNavigation/home.dart';
import 'package:practice1/bottomNavigation/setting_view.dart';
import 'package:practice1/views/homepage/home_views.dart';
import 'package:practice1/views/splash_page/splash_view.dart';

var route = {
  SplashView().routeName: (context) => SplashView(),
  HomeViews().routeName: (context) => HomeViews(),
  Home().routeName: (context) => Home(),
  FavoriteView().routeName: (context) => FavoriteView(),
  CategoryView().routeName: (context) => CategoryView(),
  SettingView().routeName: (context) => SettingView(),
};
