// Ultralytics 🚀 AGPL-3.0 License - https://ultralytics.com/license

import 'package:flutter/material.dart';
import 'package:ultralytics_yolo_example/core/core.dart';
import 'package:ultralytics_yolo_example/shared/models/models.dart';
import 'package:ultralytics_yolo_example/features/inference/presentation/widgets/model_config_card.dart';
import 'package:ultralytics_yolo_example/features/inference/presentation/screens/camera_inference_screen.dart';

/// Home screen with model configuration before starting detection
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ModelType _selectedModel = ModelType.int8;
  double _confidenceThreshold = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(
        title: 'Agrodens',
        subtitle: 'Inteligencia Agrícola',
        showBackButton: false,
      ),
      body: Column(
        children: [
          // Hero Header
          const HeroHeader(
            title: 'Conteo de Plantines',
            subtitle: 'Detección automática e\ninteligente en tiempo real',
            icon: Icons.forest_rounded,
            height: 200,
          ),

          // Content
          Expanded(
            child: AppContent(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),

                  // Model Configuration
                  ModelConfigCard(
                    selectedModel: _selectedModel,
                    confidenceThreshold: _confidenceThreshold,
                    onModelChanged: (model) {
                      setState(() => _selectedModel = model);
                    },
                    onConfidenceChanged: (value) {
                      setState(() => _confidenceThreshold = value);
                    },
                  ),

                  const SizedBox(height: 16),

                  const SizedBox(height: 16),

                  // Info Card
                  const HomeInfoCard(),

                  const SizedBox(height: 24),

                  // Start Button
                  StartDetectionButton(
                    onPressed: () => _navigateToCamera(context),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToCamera(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CameraInferenceScreen(
          initialModel: _selectedModel,
          initialConfidence: _confidenceThreshold,
        ),
      ),
    );
  }
}

class HomeInfoCard extends StatelessWidget {
  const HomeInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.info_outline,
              color: AppColors.accent,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cómo usar',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Pasa la cámara sobre los plantines. '
                  'Se contarán automáticamente al cruzar la línea.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class StartDetectionButton extends StatelessWidget {
  const StartDetectionButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 2,
          shadowColor: AppColors.primary.withValues(alpha: 0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.play_arrow_rounded, size: 28),
            SizedBox(width: 8),
            Text(
              'Iniciar Detección',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
