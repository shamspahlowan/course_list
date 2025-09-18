import 'package:flutter/material.dart';

class CourseListWidget extends StatefulWidget {
  final String title;
  final MaterialColor titleColor = Colors.green;
  final List resourcePages;
  const CourseListWidget({
    super.key,
    required this.title,
    required this.resourcePages,
  });

  @override
  State<CourseListWidget> createState() => _CourseListWidgetState();
}

class _CourseListWidgetState extends State<CourseListWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  children: [
                    Divider(height: 3, color: widget.titleColor, thickness: 1),
                    SizedBox(height: 3),
                    Divider(height: 3, color: widget.titleColor, thickness: 1),
                  ],
                ),
              ),
              SizedBox(width: 8),
              Text(
                widget.title.toString(),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 26,
                  color: widget.titleColor,
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  children: [
                    Divider(height: 3, color: widget.titleColor, thickness: 1),
                    SizedBox(height: 3),
                    Divider(height: 3, color: widget.titleColor, thickness: 1),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            child: ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              primary: false,
              shrinkWrap: true,
              itemCount: widget.resourcePages.length,
              itemBuilder: (context, index) {
                return Container(
                  padding: EdgeInsets.all(12),
                  margin: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF9E6899),
                    border: Border.all(
                      width: 2,
                      color: const Color.fromARGB(255, 49, 66, 75),
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    widget.resourcePages[index],
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 20,
                      color: const Color(0xFFFFFFFF),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
