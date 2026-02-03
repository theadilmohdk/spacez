import 'package:flutter/material.dart';

import 'package:peace_radio/feature/course/features/course/view/course_screen.dart';
import 'package:peace_radio/feature/course/features/search/model/search_model.dart';

class SearchCard extends StatelessWidget {
  final SearchModel course;
  const SearchCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(
          builder: (_) => CourseScreen(courseId: course.id ?? 1),
        ));
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage(course.imageUrl ?? '')
                  )
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.courseName?? '',
                      style: TextTheme.of(context).titleMedium,
                    ),
                    Text(
                      course.scholar?? '',
                      style: TextTheme.of(context).titleMedium,
                    ),
                    Text(
                      course.courseDescription?? '',
                      style: const TextStyle(fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
