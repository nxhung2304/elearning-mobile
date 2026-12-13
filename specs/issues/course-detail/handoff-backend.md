# Handoff to backend: Course detail and Enroll API for mobile

## Related
- [Original issue](./issue.md)
- Earlier handoff for the course list: [../home-course-list/handoff-backend.md](../home-course-list/handoff-backend.md)

## Goal
Create an issue spec in this backend repo for the mobile-facing API the mobile app needs for its Course detail screen.
Output: one issue spec file following this repo's own issue format and conventions (check `specs/issues/` and `specs/story.md`). Do not implement the API yet.

## Endpoints needed
- Course detail with its sections and lessons, plus whether the current user is enrolled.
- Enroll the current user in a course.

Both require a Bearer token (same as the existing Auth and Courses API).

## Rules already decided (mobile side)
- Only a published, not discarded course can be opened.
- Sections and lessons are listed in `position` order; discarded ones are hidden.
- Only published lessons are listed. Every published lesson title is shown even when the user is not enrolled; the app shows a lock on lessons that are not preview. Lesson content is not needed in this response.
- Mobile shows per course: title, description, teacher name, category name, level, `total_lessons`, price. Per lesson: title, lesson type, duration (if any), preview flag.
- Unenroll and payment are out of scope.

## Contract: illustrative only, not confirmed
Decide the real shape in the issue. This is the mobile side's guess:
- `GET /api/v1/courses/:id` → `{ data: { id, title, description, level, price, total_lessons, category: {id, name}, teacher: {id, name}, enrolled, sections: [{ id, title, position, lessons: [{ id, title, lesson_type, duration_seconds, is_preview, position }] }] } }`
- `POST /api/v1/courses/:id/enrollments` → the enrollment, or the updated `enrolled` flag

## Open questions for the issue to answer
- Lookup by `id` or `slug`.
- How `enrolled` is decided: only an `active` enrollment, or also `completed`. What happens when re-enrolling after `revoked` (the web controller re-activates the existing row).
- Can a course with price > 0 be enrolled without payment (the web controller does not check price today).
- Response when already enrolled (200 with the same result, or an error).
- Error bodies for: course not found or not published (404?), enroll not allowed, follow the existing `{ "error": "..." }` / `{ "errors": [...] }` convention.
- Whether this belongs to the story item "API: Courses, Sections, Lessons" (Week 22-23) or "API: Enrollments" (Week 24-25), or a new item.

## Required in the issue
Real example responses, copied from an actual call (`curl` or swagger), not hand-written:
- Detail: a course with several sections, including a preview lesson, a non-preview lesson and a lesson without duration; once not enrolled and once enrolled.
- Detail: a course with no sections.
- Enroll: success, already enrolled.
- Errors: 401 (missing or expired token), 404 (unknown or unpublished course).

The mobile side uses these to fix its data model types and write tests.

## Existing code to read first
- `app/grape/api/v1/courses.rb` (existing list endpoint and entities)
- `app/models/ability.rb` (student read rules for sections, lessons, enrollments)
- `app/controllers/enrollments_controller.rb`, `app/models/enrollment.rb` (web enroll logic, statuses)
- `app/models/section.rb`, `app/models/lesson.rb`
- `specs/story.md` Phase 5 (Week 22-23 and Week 24-25)

## How to start
In this repo, run `claude`, then paste:

> Read /Users/rightsvn-hunga/Dev/personal/elearning_mobile/specs/issues/course-detail/handoff-backend.md and create the issue spec it describes, following this repo's issue conventions.
