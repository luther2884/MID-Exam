import 'package:flutter/material.dart';

class GalleryPage extends StatelessWidget {
  // List of images and their details
  final List<Map<String, String>> images = [
    {
      'image': 'assets/images/accountancy.jpg',
      'title': 'COLLEGE OF ACCOUNTANCY',
      'description': 'The Bachelor of Science in Accountancy (BSA) is a four-year program which provides general accounting education to learners who wish to pursue a professional career as accountants, particularly as public accountants for the civil service. The program develops accounting professionals who are steeped in the core values, namely: Fortitude, Excellence, and Uprightness. The program of study is a balanced mix of general education, business and professional courses aimed at developing not only a competent professional but a morally upright citizen of the Philippines and of the world.'
    },
    {
      'image': 'assets/images/business-add.jpg',
      'title': 'COLLEGE OF BUSINESS ADMINISTRATION',
      'description': 'The Bachelor of Science in Business Administration Major in Marketing Management is a four-year program designed to produce graduates with values.  The program will equip its graduates with both technical skills and competencies of performing careers in marketing, market research, advertising and public relations that meet the needs of the fast-changing business environment.'
    },
    {
      'image': 'assets/images/css.jpg',
      'title': 'COLLEGE OF COMPUTER SCIENCE',
      'description': 'The BS Information Technology program includes the study of the utilization of both hardware and software technologies involving planning, installing, customizing, operating, managing and administering; and maintaining information technology infrastructure that provides computing solutions to address the needs of an organization.'
    },
    {
      'image': 'assets/images/education.jpg',
      'title': 'COLLEGE OF EDUCATION',
      'description': 'GRC- College of Education offers Bachelor of Secondary Education (BSEd) and Bachelor of Elementary Education (BEEd). Each is a four-year program that prepares future educators in the pedagogical field. It is based on the essential components of the teaching profession as reflected in the Professional Education courses required by the Commission on Higher Education, including but not limited to the following: philosophical foundations of education, principles of teaching, curriculum development, child and adolescent psychology, facilitating learner-centered teaching, assessment of learning, educational technology, preparation of instructional materials, and classroom management, as well as expertise in the respective fields of specialization. '
    },
    {
      'image': 'assets/images/entrep.jpg',
      'title': 'COLLEGE OF ENTREPRENEURSHIP',
      'description': 'The Bachelor of Science in Entrepreneurship is a four-year program that prepares its graduates with knowledge and skills necessary in establishing and running their own businesses.  This program will equip its graduates with the right attitudes and values in performing the entrepreneurial process which includes the finding and analyzing of opportunities, business planning, financing and business management.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    bool isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;
    int crossAxisCount = 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text("ACADEMICS"),
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,  // One image per row
          crossAxisSpacing: 8.0,  // Horizontal spacing between items
          mainAxisSpacing: 8.0,   // Vertical spacing between items
        ),
        padding: const EdgeInsets.all(8.0),  // Padding around the grid
        itemCount: images.length,  // Number of items in the list
        itemBuilder: (context, index) {
          return Card(
            elevation: 4.0,  // Add a shadow effect to each card
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),  // Rounded corners for each card
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.0),  // Round the corners of the image
              child: Column(
                children: [
                  // Display the image
                  Expanded(
                    child: Image.asset(
                      images[index]['image']!,
                      fit: BoxFit.contain,  // Use contain to prevent cropping
                    ),
                  ),
                  const SizedBox(height: 8.0),  // Space between the image and the text
                  // Display the title and description
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          images[index]['title']!,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4.0),  // Space between title and description
                        Text(
                          images[index]['description']!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
