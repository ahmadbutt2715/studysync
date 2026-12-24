import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/upload_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('upload dropdowns build with dependent fields disabled', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: UploadScreen()));

    expect(tester.takeException(), isNull);
    expect(find.text('Resource Type'), findsNothing);

    final dropdowns = tester
        .widgetList<DropdownButtonFormField<int>>(
          find.byType(DropdownButtonFormField<int>),
        )
        .toList();

    expect(dropdowns, hasLength(4));
    expect(dropdowns[1].onChanged, isNull);
    expect(dropdowns[2].onChanged, isNull);
    expect(dropdowns[3].onChanged, isNull);
  });
}
