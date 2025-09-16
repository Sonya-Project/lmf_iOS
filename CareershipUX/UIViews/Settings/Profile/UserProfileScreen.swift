//
//  UserProfileScreen.swift
//  CareershipUX
//
//  Created by Apple on 09/09/2022.
//

import SwiftUI
import SDWebImageSwiftUI
import PhotosUI

struct UserProfileScreen: View {
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    var btnBack = CustomBackButton()
    
   
    @StateObject var viewModel = pViewModel()
    
    //photo implimentation
    @State private var showingImagePicker = false
    @State private var inputImage: UIImage?
    @State private var image:Image?
   
    @State var updateImage = false

    
    func loadImage() {
        guard let inputImage = inputImage else { return }
        image = Image(uiImage: inputImage)
        
        viewModel.uploadImg(img: inputImage)
       
        
    }
    
    
    var body: some View {
        
        VStack{
            ZStack{
                Image("upper_lines")
                    .scaledToFill()
                    .frame(width: UIScreen.main.bounds.width, height:30, alignment: .top)
                    .ignoresSafeArea()
                HStack{
                    
                    CustomBackButton()
                        .frame( alignment: .leading)
                        .padding(.leading,10)
                    
                    Text("Profile")
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                        .frame(width: UIScreen.main.bounds.width-100, alignment: .center)
                        .offset(x:-10)
                    
                    Text("")
                }
                .frame(width: UIScreen.main.bounds.width, height:30, alignment: .leading)
                
            }//:End of top lines and back button
            if viewModel.hasData{
            ScrollView{
              
                //Profile image
                ZStack{
                    
                    WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\(viewModel.currentUser.data?.image ?? "")"))
                    // Supports options and context, like `.delayPlaceholder` to show placeholder only when error
                   .onSuccess { image, data, cacheType in
                       // Success
                       // Note: Data exist only when queried from disk cache or network. Use `.queryMemoryData` if you really need data
                   }
                   .resizable()
                // Resizable like SwiftUI.Image, you must use this modifier or the view will use the image bitmap size
                   .placeholder(Image(systemName: "photo"))
                // Placeholder Image
                   // Supports ViewBuilder as well
                   .placeholder {
                       Rectangle().foregroundColor(.gray)
                   }// Activity Indicator
                   .transition(.fade(duration: 0.5))
                   .scaledToFit()
                   .clipShape(Circle())
                  // Fade Transition with duration
                   .padding(.top,5)
                   .shadow(color: Color("color_shadow"),radius: 5)
                   .frame(width:(UIScreen.main.bounds.width-100)/2, height: ((UIScreen.main.bounds.width-100)/2))
                    
                   
                   Image("change_profile")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 30, height: 30, alignment: .bottomTrailing)
                        .offset(x:50,y:50)
                        .shadow(radius: 5)
                        .onTapGesture {
                            showingImagePicker = true
                        }
                    
                    
                }
                .frame(width:UIScreen.main.bounds.width-40, height: ((UIScreen.main.bounds.width-100)/2))
                
                
                
                
                CustomTextField.init(titleText: viewModel.currentUser.data?.full_name ?? "Name", descriptionText: $viewModel.name)
                
                CustomTextField.init(titleText: viewModel.currentUser.data?.email ?? "Email", descriptionText: $viewModel.email)
                    .disabled(true)
                if viewModel.currentUser.data?.phone?.count ?? 0 < 2
                {
                    CustomTextField.init(titleText: "Phone number", descriptionText: $viewModel.phNumber)
                }
                else
                {
                CustomTextField.init(titleText: viewModel.currentUser.data?.phone ?? "Phone number", descriptionText: $viewModel.phNumber)
                }
                
               // CustomTextField.init(titleText: "Name", descriptionText: $)
                
                CustomButtonPink.init(buttonText: "Update Profile")
                    .padding(.top,10)
                    .onTapGesture {
                        viewModel.updateProfile(parSearch: ["full_name" :viewModel.name ?? "","phone":viewModel.phNumber ?? ""])
                    }
                
            }
        }
            Spacer()
    
        }
        
        .onAppear(){
            viewModel.getPlaylistItem(parSearch: "")
           
        }
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
        // .ignoresSafeArea()
        .background(ThemeColor.background)
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
      //  .navigationBarItems(leading: btnBack)
        
        .overlay {
            
            
            
                        if (viewModel.showProgress)
                        {
                            ShadowedProgressViews()
                        }
            
        }
        .sheet(isPresented: $showingImagePicker) {
            ImagePicker(image: $inputImage)
            
        }
        .onChange(of: inputImage) { _ in
           
            loadImage()
            
        }
        .alert(isPresented: $viewModel.showAlert)
        {
            Alert(title: Text(viewModel.alertTxt))
        }
        
    }
}

struct UserProfileScreen_Previews: PreviewProvider {
    static var previews: some View {
        UserProfileScreen()
    }
}

struct ImagePicker: UIViewControllerRepresentable {
    
    @Binding var image: UIImage?

    func makeUIViewController(context: Context) -> PHPickerViewController {
        var config = PHPickerConfiguration()
       // config.filter = .images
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
        let parent: ImagePicker

        init(_ parent: ImagePicker) {
            self.parent = parent
        }

        func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
            picker.dismiss(animated: true)

            guard let provider = results.first?.itemProvider else { return }

            if provider.canLoadObject(ofClass: UIImage.self) {
                provider.loadObject(ofClass: UIImage.self) { image, _ in
                    self.parent.image = image as? UIImage
                }
            }
        }
    }
}
