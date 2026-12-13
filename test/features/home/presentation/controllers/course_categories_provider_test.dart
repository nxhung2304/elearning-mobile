import 'dart:io';

import 'package:elearning_mobile/features/home/data/models/course_category.dart';
import 'package:elearning_mobile/features/home/data/repositories/course_repository_impl.dart';
import 'package:elearning_mobile/features/home/presentation/controllers/course_categories_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_course_repository.dart';

void main() {
  late FakeCourseRepository repository;
  late ProviderContainer container;

  setUp(() {
    repository = FakeCourseRepository();
    container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [courseRepositoryProvider.overrideWithValue(repository)],
    );
  });

  tearDown(() => container.dispose());

  Future<List<CourseCategory>> loadedCategories() {
    container.listen(courseCategoriesProvider, (_, _) {});
    return container.read(courseCategoriesProvider.future);
  }

  test('exposes only root categories', () async {
    repository.categories = [
      CourseCategory(id: 3, name: 'Web Development', parentId: 1),
      CourseCategory(id: 2, name: 'Mobile Development'),
      CourseCategory(id: 1, name: 'Programming'),
    ];

    final categories = await loadedCategories();

    expect(categories.map((category) => category.id), [2, 1]);
  });

  test('ends in an error state when the request fails', () async {
    repository.categoriesError = HttpException('forced error');

    await expectLater(loadedCategories(), throwsA(isA<HttpException>()));
  });
}
