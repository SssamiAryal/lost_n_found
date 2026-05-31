 import 'package:hive/hive.dart';
import 'package:lost_n_found/core/constants/hive_table_constant.dart';
import 'package:lost_n_found/features/batch/domain/entities/batch_entity.dart';
import 'package:uuid/uuid.dart';


part 'batch_hive_model.g.dart';
//Box
//Adapter:convert binary to object 

@HiveType(typeId:HivetableConstant.batchTypeId)
class BatchHiveModel extends HiveObject{
  @HiveField(0)
  final String? batchId;
  @HiveField(1)
  final String batchName;
  @HiveField(2)
  final String? status;

//constructor 
//34A
//1,34A active

BatchHiveModel({String?batchId,required this.batchName,String?status}):batchId=batchId??Uuid().v4(),status=status??'active';


//ToEntity:tala bata mathi jada :get request
//1,34A active

BatchEntity ToEntity(){
  return BatchEntity(batchId: batchId,batchName:batchName,status: status);
}

//FromEntity
factory BatchHiveModel.FromEntity(BatchEntity entity){
  return BatchHiveModel(batchName: entity.batchName);
}

//ToEntityList
static List<BatchEntity>ToEntityList(List<BatchHiveModel>models){
  return models.map((model)=>model.ToEntity()).toList();
}

}