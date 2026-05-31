import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lost_n_found/core/error/failures.dart';
import 'package:lost_n_found/core/usecases/app.usecase.dart';
import 'package:lost_n_found/features/batch/data/repositories/batch_repository.dart';
import 'package:lost_n_found/features/batch/domain/entities/batch_entity.dart';
import 'package:lost_n_found/features/batch/domain/repositories/batch_repository.dart';

class CreateBatchUsecaseParms extends Equatable {
  final String batchName;

  const CreateBatchUsecaseParms({
    required this.batchName,
  });

  @override
  List<Object?> get props => [batchName];
}

final createBatchUsecaseProvider = Provider<CreateBatchUsecase>((ref) {
  return CreateBatchUsecase(
    ref.read(batchRepositoryProvider),
  );
});

class CreateBatchUsecase
    implements UsecaseWithParams<void, CreateBatchUsecaseParms> {
  final IBatchRepository _batchRepository;

  CreateBatchUsecase(this._batchRepository);

  @override
  Future<Either<Failures, void>> call(
    CreateBatchUsecaseParms params,
  ) {
    final batch = BatchEntity(
      batchName: params.batchName,
    );

    return _batchRepository.createBatch(batch);
  }
}