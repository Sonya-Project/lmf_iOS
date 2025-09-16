//
//  ImagePickerController.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 14/09/2023.
//

import Foundation
import SwiftUI


struct ImagePickerView: UIViewControllerRepresentable {
    
    typealias UIViewControllerType = UIImagePickerController
    private let onImagePicked: (UIImage) -> Void
    private let sourceType: UIImagePickerController.SourceType
    @Environment(\.presentationMode) private var presentationMode
    
    public init(sourceType: UIImagePickerController.SourceType, onImagePicked: @escaping (UIImage) -> Void) {
        self.sourceType = sourceType
        self.onImagePicked = onImagePicked
    }
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        
        let imagePickerController = UIImagePickerController()
        imagePickerController.sourceType = self.sourceType
        imagePickerController.allowsEditing = false
        imagePickerController.cameraCaptureMode = .photo
        imagePickerController.cameraFlashMode = .auto
        imagePickerController.cameraDevice = .front
        imagePickerController.delegate = context.coordinator
        imagePickerController.cameraViewTransform = CGAffineTransform(scaleX: -1, y: 1)
        return imagePickerController
        
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        return Coordinator(onDismiss: {
            self.presentationMode.wrappedValue.dismiss()
        }, onImagePicked: self.onImagePicked)
    }
    
    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        
        private let onDismiss: () -> Void
        private let onImagePicked: (UIImage) -> Void

        init(onDismiss: @escaping () -> Void, onImagePicked: @escaping (UIImage) -> Void) {
            self.onDismiss = onDismiss
            self.onImagePicked = onImagePicked
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            self.onDismiss()
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[.originalImage] as? UIImage {
                self.onImagePicked(image)
            }
            self.onDismiss()
        }
    }
}
