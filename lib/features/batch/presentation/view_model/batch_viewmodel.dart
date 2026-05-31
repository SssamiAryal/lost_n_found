import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lost_n_found/features/batch/domain/usecases/create_batch_usecase.dart';
import 'package:lost_n_found/features/batch/domain/usecases/get_all_batch_usecase.dart';
import 'package:lost_n_found/features/batch/domain/usecases/update_batch_usecase.dart';
import 'package:lost_n_found/features/batch/presentation/state/batch_state.dart';


final batchViewmodelProvider =NotifierProvider<BatchViewmodel,BatchState>((){
  return BatchViewmodel();
});

class BatchViewmodel extends Notifier<BatchState>{
late final GetAllBatchUsecase _getAllBatchUsecase;
late final UpdateBatchUsecase _updateBatchUsecase;
late final CreateBatchUsecase _createBatchUsecase;

  @override
  BatchState build() {
    //initialization

    _getAllBatchUsecase=ref.read(getAllBatchUsecaseProvider);
    _updateBatchUsecase=ref.read(updateBatchUsecaseProvider);
    _createBatchUsecase=ref.read(createBatchUsecaseProvider);
  
    
    return BatchState();
  }

  Future<void>getAllBatches()async{
    state=state.copywith(status: BatchStatus.loading);

    // wait for 2 seconds 
    Future.delayed(Duration(seconds: 2),(){});
    final result=await _getAllBatchUsecase();


    result.fold((left){
       state=state.copywith(status: BatchStatus.error,errorMessage: left.message);
    },(batches){

      state=state.copywith(status: BatchStatus.loaded,batches: batches);

    });
  }

  //Create Batch

  Future<void> createBatch(String batchName)async{
    //progrres bar 
    state=state.copywith(status: BatchStatus.loading);
    
    final result=await _createBatchUsecase(
      CreateBatchUsecaseParms(batchName: batchName)
    );

    result.fold((left){
     state=state.copywith(status: BatchStatus.error,errorMessage: left.message);
    },(right){
      state=state.copywith(
        status: BatchStatus.loaded
      );
    },
    );
  }
}