import 'dart:io';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nutrinutri/l10n/generated/app_localizations.dart';

class FoodImagePicker extends StatelessWidget {
  const FoodImagePicker({
    super.key,
    required this.image,
    required this.canUseCamera,
    required this.onPickImage,
  });
  final File? image;
  final bool canUseCamera;
  final void Function(ImageSource source) onPickImage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GestureDetector(
          onTap: () => onPickImage(ImageSource.gallery),
          child: Container(
            height: 200,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
              image: image != null
                  ? DecorationImage(image: FileImage(image!), fit: BoxFit.cover)
                  : null,
            ),
            child: image == null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.add_a_photo,
                        size: 40,
                        color: Colors.grey,
                      ),
                      const Gap(8),
                      Text(
                        l10n.loggingTapToAddPhoto,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  )
                : null,
          ),
        ),
        const Gap(16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextButton.icon(
              onPressed: canUseCamera
                  ? () => onPickImage(ImageSource.camera)
                  : null,
              icon: const Icon(Icons.camera_alt),
              label: Text(l10n.loggingCamera),
            ),
            TextButton.icon(
              onPressed: () => onPickImage(ImageSource.gallery),
              icon: const Icon(Icons.photo_library),
              label: Text(l10n.loggingGallery),
            ),
          ],
        ),
      ],
    );
  }
}
