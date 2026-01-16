import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/widget/category_card.dart';

class CategoryView extends StatelessWidget {
  CategoryView({super.key});
  final List<CategoryModel> category = [
    CategoryModel(
      imagePath: 'assets/images/business.avif',
      categoryName: 'Business',
    ),
    CategoryModel(
      imagePath: 'assets/images/entertaiment.avif',
      categoryName: 'Entertaiment',
    ),
    CategoryModel(
      imagePath: 'assets/images/general.avif',
      categoryName: 'General',
    ),
    CategoryModel(
      imagePath: 'assets/images/health.avif',
      categoryName: 'Health',
    ),
    CategoryModel(
      imagePath: 'assets/images/science.avif',
      categoryName: 'Science',
    ),
    CategoryModel(
      imagePath: 'assets/images/sports.avif',
      categoryName: 'Sports',
    ),
    CategoryModel(
      imagePath: 'assets/images/technology.jpeg',
      categoryName: 'Technology',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) =>
            CategoryCard(categoryModel: category[index]),
        itemCount: category.length,
      ),
    );
  }
}
