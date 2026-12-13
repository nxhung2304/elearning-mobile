import 'dart:io';

import 'package:elearning_mobile/app.dart';
import 'package:elearning_mobile/core/result.dart';
import 'package:elearning_mobile/features/auth/domain/entities/auth_status.dart';
import 'package:elearning_mobile/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:elearning_mobile/features/auth/presentation/viewmodel/auth_state.dart';
import 'package:elearning_mobile/features/home/data/repositories/course_repository_impl.dart';
import 'package:elearning_mobile/features/home/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../features/home/support/fake_course_repository.dart';

class _FakeAuthState extends AuthState {
  _FakeAuthState(this.status);

  final AuthStatus status;

  @override
  Future<AuthStatus> build() async => status;
}

Widget _buildApp({
  required AuthStatus authStatus,
  required FakeCourseRepository courseRepository,
}) {
  return ProviderScope(
    retry: (_, _) => null,
    overrides: [
      authStateProvider.overrideWith(() => _FakeAuthState(authStatus)),
      courseRepositoryProvider.overrideWithValue(courseRepository),
    ],
    child: const App(),
  );
}

void main() {
  late FakeCourseRepository courseRepository;

  setUp(() => courseRepository = FakeCourseRepository());

  testWidgets('shows the sign in screen when not signed in', (tester) async {
    await tester.pumpWidget(
      _buildApp(
        authStatus: AuthStatus.unauthenticated,
        courseRepository: courseRepository,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(SignInScreen), findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);
  });

  testWidgets('shows the course list on Home when signed in', (tester) async {
    await tester.pumpWidget(
      _buildApp(
        authStatus: AuthStatus.authenticated,
        courseRepository: courseRepository,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Course 1'), findsOneWidget);
    expect(find.text('Course 2'), findsOneWidget);
  });

  testWidgets(
    'shows the error message with retry when the course request fails',
    (tester) async {
      courseRepository.onGetCourses = (request) async =>
          Result.error(HttpException('forced error'));

      await tester.pumpWidget(
        _buildApp(
          authStatus: AuthStatus.authenticated,
          courseRepository: courseRepository,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.text('Không tải được khoá học'), findsOneWidget);
      expect(find.text('Thử lại'), findsOneWidget);
      expect(find.text('Course 1'), findsNothing);
    },
  );
}
