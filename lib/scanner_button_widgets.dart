import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class _CircleScannerControl extends StatelessWidget {
  const _CircleScannerControl({
    required this.icon,
    required this.onPressed,
    this.active = false,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: active
            ? Colors.white.withValues(alpha: 0.28)
            : Colors.white.withValues(alpha: 0.14),
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.35),
          width: 1.5,
        ),
      ),
      child: IconButton(
        iconSize: 28,
        color: Colors.white,
        icon: Icon(icon),
        onPressed: onPressed,
      ),
    );
  }
}

class SwitchCameraButton extends StatelessWidget {
  const SwitchCameraButton({required this.controller, super.key});

  final MobileScannerController controller;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, state, child) {
        if (!state.isInitialized || !state.isRunning) {
          return const SizedBox.shrink();
        }

        final int? availableCameras = state.availableCameras;

        if (availableCameras != null && availableCameras < 2) {
          return const SizedBox.shrink();
        }

        final IconData icon;

        switch (state.cameraDirection) {
          case CameraFacing.front:
            icon = Icons.camera_front_rounded;
          case CameraFacing.back:
            icon = Icons.cameraswitch_rounded;
          case CameraFacing.external:
            throw UnimplementedError();
          case CameraFacing.unknown:
            throw UnimplementedError();
        }

        return _CircleScannerControl(
          icon: icon,
          onPressed: () async {
            await controller.switchCamera();
          },
        );
      },
    );
  }
}

class ToggleFlashlightButton extends StatelessWidget {
  const ToggleFlashlightButton({required this.controller, super.key});

  final MobileScannerController controller;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, state, child) {
        if (!state.isInitialized || !state.isRunning) {
          return const SizedBox.shrink();
        }

        switch (state.torchState) {
          case TorchState.auto:
            return _CircleScannerControl(
              icon: Icons.flash_auto_rounded,
              active: true,
              onPressed: () async {
                await controller.toggleTorch();
              },
            );
          case TorchState.off:
            return _CircleScannerControl(
              icon: Icons.flash_off_rounded,
              onPressed: () async {
                await controller.toggleTorch();
              },
            );
          case TorchState.on:
            return _CircleScannerControl(
              icon: Icons.flash_on_rounded,
              active: true,
              onPressed: () async {
                await controller.toggleTorch();
              },
            );
          case TorchState.unavailable:
            return const _CircleScannerControl(
              icon: Icons.no_flash_rounded,
              onPressed: null,
            );
        }
      },
    );
  }
}
