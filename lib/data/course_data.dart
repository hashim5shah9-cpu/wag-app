import '../models/course.dart';

class CourseData {
  static final List<Course> courses = [
    Course(
      id: 'basic_it',
      title: 'BASIC IT COURSE',
      category: 'IT',
      categoryEnum: CourseCategory.it,
      description:
          'A comprehensive introductory course covering essential computer skills including typing, office applications, internet usage, and IT fundamentals.',
      syllabus: const [
        SyllabusItem(topic: 'Typing', description: 'English Training & Speed'),
        SyllabusItem(topic: 'Microsoft Word', description: 'Professional Documentation'),
        SyllabusItem(topic: 'Microsoft Excel', description: 'Data Entry & Report Management'),
        SyllabusItem(topic: 'Microsoft PowerPoint', description: 'Professional Presentations'),
        SyllabusItem(topic: 'Internet & Email', description: 'Web Research'),
        SyllabusItem(topic: 'IT Essentials', description: 'OS Installation & Printing'),
      ],
      duration: '3 Months',
      monthlyFee: 4000,
      icon: '💻',
    ),
    Course(
      id: 'graphic_designing',
      title: 'GRAPHIC DESIGNING',
      category: 'Graphic Design',
      categoryEnum: CourseCategory.graphicDesign,
      description:
          'Master professional graphic design tools including In-Page, CorelDRAW, Adobe Photoshop, and Adobe Illustrator for creative and commercial projects.',
      syllabus: const [
        SyllabusItem(topic: 'In-Page', description: 'Urdu Arabic Designing, Book Composing'),
        SyllabusItem(topic: 'CorelDRAW', description: 'Banner, Logo making, Illustration'),
        SyllabusItem(topic: 'Adobe Photoshop', description: 'Photo Editing, Album Making'),
        SyllabusItem(topic: 'Adobe Illustrator', description: 'Logo, Illustrations, Digital Artwork'),
      ],
      duration: '5 Months',
      monthlyFee: 5000,
      icon: '🎨',
    ),
    Course(
      id: 'short_graphic',
      title: 'SHORT GRAPHIC',
      category: 'Graphic Design',
      categoryEnum: CourseCategory.graphicDesign,
      description:
          'A focused short course on the two most essential graphic design software — Adobe Photoshop and Adobe Illustrator.',
      syllabus: const [
        SyllabusItem(topic: 'Adobe Photoshop', description: 'Photo Editing, Album Making'),
        SyllabusItem(topic: 'Adobe Illustrator', description: 'Logo, Illustrations, Digital Artwork'),
      ],
      duration: '3 Months',
      monthlyFee: 5000,
      icon: '✏️',
    ),
    Course(
      id: 'dit',
      title: 'DIT - DIPLOMA IN IT',
      category: 'Diploma',
      categoryEnum: CourseCategory.diploma,
      description:
          'A comprehensive one-year diploma program covering office applications, graphic design, web development, hardware, and freelancing skills. This is our flagship program designed for complete IT mastery.',
      syllabus: const [
        SyllabusItem(topic: 'Typing', description: 'English Typing & Speed'),
        SyllabusItem(topic: 'Microsoft Word', description: 'Professional Documentation'),
        SyllabusItem(topic: 'Microsoft Excel', description: 'Data Entry & Report Management'),
        SyllabusItem(topic: 'Microsoft PowerPoint', description: 'Professional Presentations'),
        SyllabusItem(topic: 'In-Page', description: 'Urdu Arabic Designing, Book Composing'),
        SyllabusItem(topic: 'CorelDRAW', description: 'Banner, Logo making, Illustration'),
        SyllabusItem(topic: 'Adobe Photoshop', description: 'Photo Editing, Album Making'),
        SyllabusItem(topic: 'Adobe Illustrator', description: 'Logo, Illustrations, Digital Artwork'),
        SyllabusItem(topic: 'Web Designing', description: 'HTML, CSS, Bootstrap'),
        SyllabusItem(topic: 'Windows Installations & Hardware', description: 'Printing'),
        SyllabusItem(topic: 'Freelancing & Online Earning', description: 'Building & Online Earning'),
      ],
      semesters: const [
        Semester(
          title: 'Semester 1',
          duration: '3 Months',
          subjects: [
            SyllabusItem(topic: 'Typing', description: 'English Typing & Speed'),
            SyllabusItem(topic: 'Microsoft Word', description: 'Professional Documentation'),
            SyllabusItem(topic: 'Microsoft Excel', description: 'Data Entry & Report Management'),
            SyllabusItem(topic: 'Microsoft PowerPoint', description: 'Professional Presentations'),
          ],
        ),
        Semester(
          title: 'Semester 2',
          duration: '3 Months',
          subjects: [
            SyllabusItem(topic: 'In-Page', description: 'Urdu Arabic Designing, Book Composing'),
            SyllabusItem(topic: 'CorelDRAW', description: 'Banner, Logo making, Illustration'),
          ],
        ),
        Semester(
          title: 'Semester 3',
          duration: '3 Months',
          subjects: [
            SyllabusItem(topic: 'Adobe Photoshop', description: 'Photo Editing, Album Making'),
            SyllabusItem(topic: 'Adobe Illustrator', description: 'Logo, Illustrations, Digital Artwork'),
          ],
        ),
        Semester(
          title: 'Semester 4',
          duration: '3 Months',
          subjects: [
            SyllabusItem(topic: 'Web Designing', description: 'HTML, CSS, Bootstrap'),
            SyllabusItem(topic: 'Windows Installations & Hardware', description: 'Printing'),
            SyllabusItem(topic: 'Freelancing & Online Earning', description: 'Building & Online Earning'),
          ],
        ),
      ],
      duration: '1 Year',
      monthlyFee: 4000,
      isPremium: true,
      icon: '🎓',
    ),
    Course(
      id: 'video_editing',
      title: 'VIDEO EDITING',
      category: 'Video Editing',
      categoryEnum: CourseCategory.videoEditing,
      description:
          'Learn professional video editing using WonderShare Filmora including intro making, vlog editing, and slow motion effects.',
      syllabus: const [
        SyllabusItem(topic: 'WonderShare Filmora', description: 'Intro Making, Vlog Editing, Slow Motion'),
      ],
      duration: '2 Months',
      monthlyFee: 4000,
      icon: '🎬',
    ),
    Course(
      id: 'web_development',
      title: 'WEB DEVELOPMENT',
      category: 'Web Development',
      categoryEnum: CourseCategory.webDevelopment,
      description:
          'A comprehensive web development course covering front-end and back-end technologies, frameworks, and freelancing skills for building and earning online.',
      syllabus: const [
        SyllabusItem(topic: 'HTML', description: 'Website Structure'),
        SyllabusItem(topic: 'CSS', description: 'Website Structure Designing'),
        SyllabusItem(topic: 'BootStrap', description: 'CSS Framework'),
        SyllabusItem(topic: 'TailWind', description: 'CSS Framework'),
        SyllabusItem(topic: 'JavaScript', description: 'Dynamic Update Content'),
        SyllabusItem(topic: 'PHP', description: 'Server Side Language'),
        SyllabusItem(topic: 'MySQL', description: 'Website Database'),
        SyllabusItem(topic: 'Freelancing Skills', description: 'Building & Online Earning'),
      ],
      duration: '6 Months',
      monthlyFee: 6000,
      icon: '🌐',
    ),
    Course(
      id: 'cit',
      title: 'CIT - CERTIFICATE IN IT',
      category: 'IT',
      categoryEnum: CourseCategory.it,
      description:
          'A comprehensive certificate program covering office applications, graphic design basics, internet skills, and IT essentials.',
      syllabus: const [
        SyllabusItem(topic: 'Typing', description: 'English & Urdu Training & Speed'),
        SyllabusItem(topic: 'Microsoft Word', description: 'Professional Documentation'),
        SyllabusItem(topic: 'Microsoft Excel', description: 'Data Entry & Report Management'),
        SyllabusItem(topic: 'Microsoft PowerPoint', description: 'Professional Presentations'),
        SyllabusItem(topic: 'In-Page', description: 'Urdu Arabic Designing, Book Composing'),
        SyllabusItem(topic: 'CorelDRAW', description: 'Banner, Logo making, Illustration'),
        SyllabusItem(topic: 'Internet & Email', description: 'Web Research'),
        SyllabusItem(topic: 'IT Essentials', description: 'OS Installation & Printing'),
      ],
      duration: '6 Months',
      monthlyFee: 4000,
      icon: '📜',
    ),
  ];

  static final List<Course> featuredCourses = [
    courses[0], // Basic IT
    courses[1], // Graphic Designing
    courses[5], // Web Development
    courses[3], // DIT
  ];

  static List<Course> searchCourses(String query) {
    if (query.isEmpty) return courses;
    final lowerQuery = query.toLowerCase();
    return courses.where((course) {
      return course.title.toLowerCase().contains(lowerQuery) ||
          course.category.toLowerCase().contains(lowerQuery) ||
          course.syllabus.any((s) =>
              s.topic.toLowerCase().contains(lowerQuery) ||
              s.description.toLowerCase().contains(lowerQuery));
    }).toList();
  }

  static List<Course> filterByCategory(String category) {
    if (category == 'All') return courses;
    return courses.where((course) => course.category == category).toList();
  }

  static List<String> get categories => [
        'All',
        'IT',
        'Graphic Design',
        'Web Development',
        'Video Editing',
        'Diploma',
      ];
}
