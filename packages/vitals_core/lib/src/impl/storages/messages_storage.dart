import 'package:injectable/injectable.dart';
import 'package:vitals_core/src/api/storage/memory/memory_key_storage.dart';
import 'package:vitals_core/src/model/message/message.dart';
import 'package:vitals_utils/vitals_utils.dart';

@lazySingleton
base class MessagesStorage extends MemoryKeyStorage<String, List<Message>> {
  MessagesStorage(super.operationService);

  @disposeMethod
  @override
  Either<BaseError, Unit> close() => super.close();
}
