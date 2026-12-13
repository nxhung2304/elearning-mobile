// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'courses_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CoursesController)
final coursesControllerProvider = CoursesControllerProvider._();

final class CoursesControllerProvider
    extends $AsyncNotifierProvider<CoursesController, CourseListState> {
  CoursesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'coursesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$coursesControllerHash();

  @$internal
  @override
  CoursesController create() => CoursesController();
}

String _$coursesControllerHash() => r'e8601eb9ec76e9231c772b0bd29d3d959d2cc0c0';

abstract class _$CoursesController extends $AsyncNotifier<CourseListState> {
  FutureOr<CourseListState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<CourseListState>, CourseListState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CourseListState>, CourseListState>,
              AsyncValue<CourseListState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
