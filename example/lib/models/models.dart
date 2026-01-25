import 'package:ultralytics_yolo/models/yolo_task.dart';

enum ModelType {
  float32('best_float32', YOLOTask.detect),
  float16('best_float16', YOLOTask.detect),
  int8('best_int8', YOLOTask.detect);

  final String modelName;
  final YOLOTask task;

  const ModelType(this.modelName, this.task);

  String get displayName {
    switch (this) {
      case ModelType.float32:
        return 'Float32';
      case ModelType.float16:
        return 'Float16';
      case ModelType.int8:
        return 'Int8';
    }
  }
}

enum SliderType { none, numItems, confidence, iou }
