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
    extends $AsyncNotifierProvider<CoursesController, List<Course>> {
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

String _$coursesControllerHash() => r'0fd4348ac721ba25e9746a4ab654395ac2f8e656';

abstract class _$CoursesController extends $AsyncNotifier<List<Course>> {
  FutureOr<List<Course>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Course>>, List<Course>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Course>>, List<Course>>,
              AsyncValue<List<Course>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
