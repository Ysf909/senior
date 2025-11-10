
class MainNavModel {
  final int index;
  const MainNavModel({this.index = 0});
  MainNavModel copyWith({int? index}) => MainNavModel(index: index ?? this.index);
}
