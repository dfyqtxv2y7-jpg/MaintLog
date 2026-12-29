//
//  CameraImagePicker.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 29/12/2026.
//

import SwiftUI
import UIKit


struct CameraImagePicker: UIViewControllerRepresentable {
    let onImagePicked: (UIImage?) -> Void
    
    func makeCoordinator() -> Coordinator{
        Coordinator(onImagePicked: onImagePicked)
    }
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.allowsEditing = false
        picker.delegate = context.coordinator
        return picker
    }
    
    func updateUIViewController(
            _ uiViewController: UIImagePickerController,
            context: Context
        ) {}

        final class Coordinator: NSObject,
                                UINavigationControllerDelegate,
                                UIImagePickerControllerDelegate {
            private let onImagePicked: (UIImage?) -> Void

            init(onImagePicked: @escaping (UIImage?) -> Void) {
                self.onImagePicked = onImagePicked
            }

            func imagePickerController(
                _ picker: UIImagePickerController,
                didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]
            ) {
                let image = info[.originalImage] as? UIImage
                onImagePicked(image)
            }

            func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
                onImagePicked(nil)
            }
        }
}
