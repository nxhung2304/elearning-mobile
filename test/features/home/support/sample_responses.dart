const coursesPageResponse = {
  'data': [
    {
      'id': 150,
      'title': 'Free Intro to Web Development',
      'slug': 'free-intro-to-web-development',
      'level': 'intermediate',
      'price': '0.0',
      'total_lessons': 5,
      'category': {'id': 3, 'name': 'Web Development'},
      'teacher': {'id': 2, 'name': 'Teacher User'},
    },
    {
      'id': 1,
      'title': 'Ruby on Rails for Beginners',
      'slug': 'ruby-on-rails-for-beginners',
      'level': 'beginner',
      'price': '99.99',
      'total_lessons': 12,
      'category': {'id': 1, 'name': 'Programming'},
      'teacher': {'id': 2, 'name': 'Teacher User'},
    },
  ],
  'meta': {'page': 1, 'per_page': 20, 'total_pages': 1, 'total_count': 2},
};

const emptyCoursesResponse = {
  'data': [],
  'meta': {'page': 1, 'per_page': 20, 'total_pages': 1, 'total_count': 0},
};

const pastLastPageResponse = {
  'data': [],
  'meta': {'page': 999, 'per_page': 20, 'total_pages': 1, 'total_count': 1},
};

const courseWithoutTeacherNameResponse = {
  'data': [
    {
      'id': 7,
      'title': 'Course Without Teacher Name',
      'slug': 'course-without-teacher-name',
      'level': 'advanced',
      'price': '10.0',
      'total_lessons': 3,
      'category': {'id': 2, 'name': 'Mobile Development'},
      'teacher': {'id': 9, 'name': null},
    },
  ],
  'meta': {'page': 1, 'per_page': 20, 'total_pages': 1, 'total_count': 1},
};

const courseCategoriesResponse = {
  'data': [
    {'id': 3, 'name': 'Web Development', 'parent_id': 1},
    {'id': 2, 'name': 'Mobile Development', 'parent_id': null},
    {'id': 1, 'name': 'Programming', 'parent_id': null},
  ],
};
