import 'package:course_list/course_list_widget.dart';
import 'package:flutter/material.dart';

class CourseList extends StatefulWidget {
  const CourseList({super.key});

  @override
  State<CourseList> createState() => _CourseListState();
}

class _CourseListState extends State<CourseList> {
  List<Map<String, dynamic>> courseData = [
    {
      "title": "Introduction to HTML",
      "pages": ["What is HTML", "History of HTML"],
    },
    {
      "title": "Getting Started with HTML",
      "pages": [
        "HTML Document Structure",
        "Doctype Declaration",
        "Head & Body Functions",
        "Writing Your First HTML Page",
      ],
    },
    {
      "title": "Text Basics",
      "pages": [
        "Headings (h1 - h6)",
        "Paragraphs",
        "Line Break & Horizontal Rule",
        "Comments in HTML",
      ],
    },
    {
      "title": "Text Formatting & Links",
      "pages": [
        "Bold, Italic, Underline, Strong, Emphasize",
        "Superscript & Subscript",
        "Anchor Tag (Creating links)",
        "Link Attributes (Href, target)",
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Subject",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
        ),
        actions: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Row(
              children: [
                Icon(Icons.star),
                SizedBox(width: 3),
                Text(
                  "500",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: courseData.length,
            itemBuilder: (context, index) {
              return CourseListWidget(
                title: courseData[index]["title"],
                resourcePages: courseData[index]["pages"],
              );
            },
          ),
        ),
      ),
    );
  }
}
