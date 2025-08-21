import 'package:flutter/material.dart';
import 'package:section_11_news_app/models/category_model.dart';
import 'package:section_11_news_app/widgets/category_card.dart';

class CategoriesListView extends StatelessWidget {
   CategoriesListView({super.key});

  final List<CategoryModel> categories = [
    CategoryModel(images: 'assets/general.avif', categoryName: 'General'),
              CategoryModel(images: 'assets/technology.jpeg', categoryName: 'Technology'),
    CategoryModel(images: 'assets/business.avif', categoryName: 'Business'),
       CategoryModel(images: 'assets/health.avif', categoryName: 'Health'),
        CategoryModel(images: 'assets/science.avif', categoryName: 'Science'),
         CategoryModel(images: 'assets/sports.avif', categoryName: 'Sports'),
    
    ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return CategoryCard(
              category: categories[index],
            );
          }),
    );
  }
}
