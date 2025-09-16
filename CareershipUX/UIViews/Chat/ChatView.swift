//
//  ChatView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 08/10/2023.
//

import SwiftUI
import SDWebImageSwiftUI
import PhotosUI
import Photos
import ImageViewer
import ImageViewerRemote

struct ChatView: View {
    @Environment(\.dismiss) var dismiss
    @State private var openCameraOption: Bool = false
    @ObservedObject var viewModel: ChatViewModel
    @EnvironmentObject var profile: TabBarViewModel
    @State private var image: UIImage?
    @State private var isCameraSelected: Bool = false
    @State private var isGallerySelected: Bool = false
    @State private var viewImage: Bool = false
    @State private var imageViewerURL: String = ""
    
    
    @State private var al: Bool = false
    
    var id: Int
    var senderImage: String
    var name: String
    
    init(id: Int,senderImage: String,name: String) {
        self.id = id
        self.senderImage = senderImage
        self.name = name
        self.viewModel = ChatViewModel(self.id)
    }
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            VStack {
                topNav
                ScrollViewReader { proxy in
                    ScrollView(showsIndicators: true) {
                        LazyVStack(spacing: 10) {
                            ForEach(viewModel.messages,id: \.id) { message in
                                if (message.from ?? -1) == self.id {
                                    ReceiverBubbleView(message: message.message ?? "", time: message.time?.formatSenderMessageTime(fromFormat: "yyyy-dd-dd'T'HH:mm:ss.SSS'Z'") ?? "",type: message.type ?? "")
                                        .id(message.id ?? -1)
                                        .onTapGesture {
                                            if (message.type ?? "") == "document" {
                                                self.imageViewerURL = "\(NetworkManager.shared.imageURL)\(message.message ?? "")"
                                                viewImage.toggle()
                                            }
                                        }
                                } else {
                                    SenderBubbleView(message: message.message ?? "", time: message.time?.formatSenderMessageTime(fromFormat: "yyyy-dd-dd'T'HH:mm:ss.SSS'Z'") ?? "",type: message.type ?? "")
                                            .id(message.id ?? -1)
                                            .onTapGesture {
                                                if (message.type ?? "") == "document" {
                                                    self.imageViewerURL = "\(NetworkManager.shared.imageURL)\(message.message ?? "")"
                                                    viewImage.toggle()
                                                }
                                            }
                                }
                            }
                            .padding(.horizontal,24)
                        }
                    }
                    .onChange(of: viewModel.messages.last?.id ?? -1) { id in
                        withAnimation {
                            proxy.scrollTo(viewModel.messages.last?.id ?? -1, anchor: .bottom)
                        }
                    }
                    .onTapGesture {
                        UIApplication.shared.endEditing()
                    }
                    
                    HStack(spacing: 10) {
                        
                        WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(profile.profile?.image ?? "")")).onSuccess { image, data, cache in
                        }
                        .resizable()
                        .placeholder {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(.white)
                                .frame(width: 40,height: 40)
                            
                        }
                        .scaledToFill()
                        .frame(width: 40,height: 40)
                        .cornerRadius(12, corners: .allCorners)
                        
                        HStack {
                            TextField("Write a message", text: $viewModel.messageText, onEditingChanged: { (editingChanged) in
                                if editingChanged {
                                    withAnimation {
                                        proxy.scrollTo(viewModel.messages.last?.id ?? -1, anchor: .bottom)
                                    }
                                }
                            })
                                .font(.custom(CustomFontInter.Medium, size: 12))
                                .padding(.leading,20)
                                .onChange(of: viewModel.messageText) { newValue in
                                    SocketIOManager.sharedInstance.typingMessage(to: self.id)
                                }
                                .onReceive(
                                    viewModel.$messageText
                                        .debounce(for: .seconds(1.5), scheduler: DispatchQueue.main)) {
                                            guard !$0.isEmpty else { return }
                                            SocketIOManager.sharedInstance.typingEndMessage(to: self.id)
                                        }
                            Button {
                                openCameraOption.toggle()
                            } label: {
                                Image(systemName: "camera.fill")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 24,height: 24)
                                    .foregroundColor(ThemeColor.unSelectedGray)
                            }
                            .padding(.trailing,10)
                            
                            Button {
                                guard !viewModel.messageText.isEmpty else {return}
                                viewModel.sendMessage(text: viewModel.messageText, to: self.id, from:profile.profile?.id ?? -1)
                                viewModel.messageText = ""
                            } label: {
                                Image("send")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 24,height: 24)
                            }
                            .padding(.trailing,10)
                        }
                        
                        .frame(height: 40)
                        .background(.white)
                        .clipShape(Capsule())
                    }
                    .padding(.horizontal,24)
                    .padding(.vertical,10)
                }
            }
            .navigationBarBackButtonHidden(true)
        }
        .overlay(ImageViewerRemote(imageURL: self.$imageViewerURL, viewerShown: self.$viewImage))
        .onAppear{
            self.viewModel.getMessages(id: self.id)
            SocketIOManager.sharedInstance.readMessages(to: profile.profile?.id ?? -1,
                                                from: self.id)
            UIScrollView.appearance().keyboardDismissMode = .interactive
        }
        
        .confirmationDialog("Select an option", isPresented: $openCameraOption, titleVisibility: .visible) {
            Button {
                self.isCameraSelected = true
            } label: {
                Text("Camera")
            }
            
            Button {
                self.isGallerySelected = true
            } label: {
                Text("Gallery")
            }
        }
        .fullScreenCover(isPresented: $isGallerySelected, onDismiss: dismissImageCameraSelection) {
            ImagePicker(image: $image)
        }
        .fullScreenCover(isPresented: $isCameraSelected, onDismiss: dismissImageCameraSelection) {
//            PhotoPicker(image: self.$image, isActive: $isCameraSelected)
            ImagePickerView(sourceType: .camera) { image in
                self.image = image
            }
        }
        .alert(isPresented: $viewModel.isFailed) {
            Alert(
                title: Text("Error"),
                message: Text("\(viewModel.errorMessage)")
            )
        }
    }
    
    func dismissImageCameraSelection() {
        if let image = self.image {
            self.viewModel.uploadImage(image: image,to: self.id, from:profile.profile?.id ?? -1)
        }
    }
    
    
    var topNav: some View {
        HStack {
            Button {
                UIApplication.shared.endEditing()
                dismiss()
            } label: {
                Image("BackArrow")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 21)
            }
            
            Text(self.name)
                .font(.custom(CustomFontInter.Bold, size: 22))
            Spacer()
            
            WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(self.senderImage)")).onSuccess { image, data, cache in
            }
            .resizable()
            .placeholder {
                RoundedRectangle(cornerRadius: 12)
                    .fill(.white)
                    .frame(width: 40,height: 40)
                
            }
            .scaledToFill()
            .frame(width: 40,height: 40)
            .cornerRadius(12, corners: .allCorners)
            
        }
        .padding(.horizontal,24)
    }
}

#Preview {
    ChatView(id: -1,senderImage: "",name: "")
}




struct PhotoPicker: UIViewControllerRepresentable {
    @Binding var image: UIImage?
    @Binding var isActive : Bool
    func makeUIViewController(context: Context) -> PHPickerViewController {
        var config = PHPickerConfiguration()
        config.filter = .images
        let picker = PHPickerViewController(configuration: config)
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: PHPickerViewController, context: Context) {

    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, PHPickerViewControllerDelegate {
        let parent: PhotoPicker

        init(_ parent: PhotoPicker) {
            self.parent = parent
        }

        func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
            DispatchQueue.main.async {
                picker.dismiss(animated: true)
            }
           

            guard let provider = results.first?.itemProvider else { return }

            if provider.canLoadObject(ofClass: UIImage.self) {
                provider.loadObject(ofClass: UIImage.self) { image, _ in
                    self.parent.image = image as? UIImage
                    self.parent.isActive = false
                }
            }
        }
    }
}
