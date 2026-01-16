import 'package:flutter/material.dart';
import 'package:news_app/widget/category_view.dart';
import 'package:news_app/widget/news_app_bar.dart';
import 'package:news_app/widget/news_list_view_builder.dart';


class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: NewsAppAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: CategoryView(),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 12,
              ),
            ),
           NewsListViewBuilder(category: 'technology',),
          ],
        ),
      )
    );
  }
}



