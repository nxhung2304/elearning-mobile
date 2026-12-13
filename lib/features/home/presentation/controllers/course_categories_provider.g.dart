// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_categories_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(courseCategories)
final courseCategoriesProvider = CourseCategoriesProvider._();

final class CourseCategoriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CourseCategory>>,
          List<CourseCategory>,
          FutureOr<List<CourseCategory>>
        >
    with
        $FutureModifier<List<CourseCategory>>,
        $FutureProvider<List<CourseCategory>> {
  CourseCategoriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'courseCategoriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$courseCategoriesHash();

  @$internal
  @override
  $FutureProviderElement<List<CourseCategory>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CourseCategory>> create(Ref ref) {
    return courseCategories(ref);
  }
}

String _$courseCategoriesHash() => r'0fb9bccc57bf9877e322aad7502c4334d9ede4eb';
