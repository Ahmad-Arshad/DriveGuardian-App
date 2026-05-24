import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

import '../models/yolo_detection.dart';

class YoloTfliteService {
  Interpreter? _interpreter;
  List<String> _labels = [];

  final int inputSize = 640;

  
  final double confidenceThreshold = 0.01;

  Future<void> loadModel() async {
    _interpreter = await Interpreter.fromAsset('assets/models/best.tflite');

    final labelsRaw = await rootBundle.loadString('assets/models/labels.txt');
    _labels = labelsRaw
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    print('YOLO input shape: ${_interpreter!.getInputTensor(0).shape}');
    print('YOLO output shape: ${_interpreter!.getOutputTensor(0).shape}');
    print('YOLO labels: $_labels');
  }

  Float32List _imageToInput(img.Image image) {
    final fixedImage = img.bakeOrientation(image);

    final resized = img.copyResize(
      fixedImage,
      width: inputSize,
      height: inputSize,
    );

    final input = Float32List(1 * inputSize * inputSize * 3);

    int index = 0;

    for (int y = 0; y < inputSize; y++) {
      for (int x = 0; x < inputSize; x++) {
        final pixel = resized.getPixel(x, y);

        input[index++] = pixel.r / 255.0;
        input[index++] = pixel.g / 255.0;
        input[index++] = pixel.b / 255.0;
      }
    }

    return input;
  }

  List<YoloDetection> runOnImage(img.Image image) {
    if (_interpreter == null) {
      throw Exception('Model not loaded');
    }

    final input = _imageToInput(image).reshape([
      1,
      inputSize,
      inputSize,
      3,
    ]);

    final outputShape = _interpreter!.getOutputTensor(0).shape;

    final output = List.generate(
      outputShape[0],
      (_) => List.generate(
        outputShape[1],
        (_) => List.filled(outputShape[2], 0.0),
      ),
    );

    _interpreter!.run(input, output);

    return _parseOutput(output[0]);
  }

  List<YoloDetection> _parseOutput(List<List<double>> rawOutput) {
    List<List<double>> rows = rawOutput;

    // Converts [10, 8400] to [8400, 10]
    if (rows.isNotEmpty && rows.length < rows[0].length) {
      rows = _transpose(rows);
    }

    double bestScoreOverall = 0;
    int bestClassOverall = -1;
    double bestX = 0;
    double bestY = 0;
    double bestW = 0;
    double bestH = 0;

    for (final row in rows) {
      if (row.length < 10) continue;

      final x = row[0];
      final y = row[1];
      final w = row[2];
      final h = row[3];

      double bestClassScore = 0;
      int bestClassIndex = 0;

      // Output is: x, y, w, h, class1, class2, class3, class4, class5, class6
      for (int i = 4; i < row.length; i++) {
        if (row[i] > bestClassScore) {
          bestClassScore = row[i];
          bestClassIndex = i - 4;
        }
      }

      if (bestClassIndex < _labels.length &&
          bestClassScore > bestScoreOverall) {
        bestScoreOverall = bestClassScore;
        bestClassOverall = bestClassIndex;
        bestX = x;
        bestY = y;
        bestW = w;
        bestH = h;
      }
    }

    final bestLabel =
        bestClassOverall >= 0 && bestClassOverall < _labels.length
            ? _labels[bestClassOverall]
            : 'none';

    print('Max YOLO score: $bestScoreOverall label: $bestLabel');


    if (bestScoreOverall < confidenceThreshold) {
      return [];
    }

    return [
      YoloDetection(
        label: bestLabel,
        confidence: bestScoreOverall,
        x: bestX,
        y: bestY,
        width: bestW,
        height: bestH,
      ),
    ];
  }

  List<List<double>> _transpose(List<List<double>> matrix) {
    final rows = matrix.length;
    final cols = matrix[0].length;

    return List.generate(
      cols,
      (c) => List.generate(rows, (r) => matrix[r][c]),
    );
  }

  void close() {
    _interpreter?.close();
  }
}