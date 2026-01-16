import 'package:flutter/material.dart';
import 'package:news_app/widget/category_views_app_bar.dart';
import 'package:news_app/widget/news_list_view_builder.dart';

class CategoryViews extends StatelessWidget {
  final String categoryName;
  const CategoryViews({super.key , required this.categoryName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CategoryViewsAppbar(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CustomScrollView(
        slivers: [
          NewsListViewBuilder( category: categoryName,),
        ],
            ),
      ),
    );
  }
}