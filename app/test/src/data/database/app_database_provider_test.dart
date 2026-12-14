import 'package:flutter_test/flutter_test.dart';
import 'package:na_vrh/src/data/database/app_database_provider.dart';

import '../../../helpers/provider_container.dart';

void main() {
  test('disposing the container closes the database', () async {
    // given
    final container = createContainer(overrides: [inMemoryExecutorOverride()]);
    final db = container.read(appDatabaseProvider);
    await db.customSelect('select 1').get();

    // when
    container.dispose();
    // close() is asynchronous, so let it finish before querying.
    await pumpEventQueue();

    // then
    await expectLater(db.customSelect('select 1').get(), throwsStateError);
  });
}
