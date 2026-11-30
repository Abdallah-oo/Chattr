import 'package:chattr/core/services/supabase/supabase_error.dart';
import 'package:chattr/features/private_chats/data/models/private_message_model.dart';
import 'package:dartz/dartz.dart';

abstract interface class FetchPrivateMessagesRepo {
  Future<Either<SupabaseError, List<PrivateMessageModel>>>
  fetchInitialMessages({required String chatId, required int pageSize});

  Future<Either<SupabaseError, List<PrivateMessageModel>>> fetchMoreMessages({
    required String chatId,
    required DateTime before,
    required int pageSize,
  });

  Future<Either<SupabaseError, Unit>> markMessagesAsRead(
    List<String> messageIds,
  );

  Future<Either<SupabaseError, Unit>> deleteMessages(List<String> messageIds);

  Future<Either<SupabaseError, Unit>> editMessage({
    required String messageId,
    required String content,
  });


  Future<Either<String, List<PrivateMessageModel>>> getLocalMessages({
    required String chatId,
    required int limit,
  });

  Future<Either<String, Unit>> saveMessageLocally(PrivateMessageModel message);

  Future<Either<String, Unit>> deleteMessageLocally(String messageId);

  Future<Either<String, PrivateMessageModel?>> getLocalMessage(
    String messageId,
  );
}
