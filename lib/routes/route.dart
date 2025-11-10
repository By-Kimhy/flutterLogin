import 'package:practice1/views/homepage/main_view.dart';
import 'package:practice1/views/login/login_view.dart';
import 'package:practice1/views/product_detail/product_detail.dart';
import 'package:practice1/views/splash_page/splash_view.dart';

import '../views/bottomNavigation/category_view.dart';
import '../views/bottomNavigation/favorite_view.dart';
import '../views/bottomNavigation/home.dart';
import '../views/bottomNavigation/setting_view.dart';

var route = {
  SplashView().routeName: (context) => SplashView(),
  HomeViews().routeName: (context) => HomeViews(),
  Home().routeName: (context) => Home(),
  FavoriteView().routeName: (context) => FavoriteView(),
  CategoryView().routeName: (context) => CategoryView(),
  SettingView().routeName: (context) => SettingView(),
  ProductDetailView().routeName: (context) => ProductDetailView(),
  LoginPage().routeName: (context) => LoginPage(),
};
