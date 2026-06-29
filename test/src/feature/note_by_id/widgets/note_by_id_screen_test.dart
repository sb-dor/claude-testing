@Tags(['widget'])
library;

import 'package:claude_testing/src/common/dependencies/dependencies.dart';
import 'package:claude_testing/src/feature/note_by_id/widgets/note_by_id_config_widget.dart';
import 'package:claude_testing/src/feature/note_creation/data/note_creation_repository.dart';
import 'package:claude_testing/src/feature/notes/models/note.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../util/pump_screen.dart';

void main() {
  late Dependencies deps;

  setUp(() async => deps = await createTestDependencies());
  tearDown(() => deps.database.close());

  testWidgets('loads the note by id and hands off to the edit form', (tester) async {
    // Seed a real row so the loader resolves a genuine note.
    final saved = await NoteCreationRepositoryImpl(database: deps.database).save(
      Note(
        id: Note.unsavedId,
        title: 'Shopping',
        content: 'Eggs and bread',
        pinned: false,
        createdAt: DateTime(2024),
        updatedAt: DateTime(2024),
      ),
    );

    await tester.pumpScreen(
      NoteByIdConfigWidget(noteId: saved.id),
      dependencies: deps,
    );
    // Flush the by-id load and the loader→editor handoff.
    await tester.pumpAndSettle();

    // The edit form is open in edit mode with the loaded content.
    expect(find.text('Edit note'), findsOneWidget);
    expect(find.text('Eggs and bread'), findsOneWidget);
  });
}
