//
//  SettingHome.swift
//  CareershipUX
//
//  Created by Apple on 09/09/2022.
//




import SwiftUI
import SDWebImageSwiftUI

struct SettingHome: View {
    @AppStorage("IsLoggedIn") var isLoggedIn:Bool = false
    @Environment(\.openURL) var openURL
    let layoutCategory = [
        GridItem(.adaptive(minimum: 160 ,maximum: 160))
    ]
    
  //  @StateObject var viewModel = connectViewModel()
    @State var currentState="first"
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @State var isTrueForMentee = false
    @AppStorage("homeScreen") var isHomeViewActive:Bool = false
    var arrS = [1,2,3,4,5,67,88,9,0,0,8,65,4,3,34]
  
   
    
    @State var isTrueForABout = false
    @State var isTrueForProfile = false
    @State var isTrueForContactUs = false
    @State var isTrueForInteresttag = false
    @State var isTrueForSubscription = false
    
    var userInfor = User()
    @AppStorage("user_info") var appSotargeUserInfo : Data = Data()
    init(){
        guard let valFrom = try? JSONDecoder().decode(User.self, from: appSotargeUserInfo) else {return}
        
        userInfor = valFrom
    }
    
    
var body: some View {
NavigationView{
VStack{

ZStack{
    
VStack{


//MARK: - Profile Edit
    HStack{
        
        
        WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\(userInfor.image ?? "")"))
            .onSuccess {
            image, data, cacheType in
            // Success
            // Note: Data exist only when queried from disk cache or network. Use `.queryMemoryData` if you really need data
        }
        .resizable()
         // Resizable like SwiftUI.Image, you must use this modifier or the view will use the image bitmap size
        .placeholder(Image(systemName: "photo")) // Placeholder Image
         // Supports ViewBuilder as well
        .placeholder {
            Circle()
                .fill(AngularGradient(gradient: Gradient(colors: [.randomC(),.gray]), center: .center))
                 .blur(radius: 5)
                 .shadow(color: .black, radius: 6)
                 .blur(radius: 8, opaque: false)
        } // Activity Indicator
        .transition(.fade(duration: 0.5))
        .scaledToFill()
        .frame(width: 35, height: 35)
        .clipShape(Circle())
            .cornerRadius(4)
            .shadow(radius: 2)
    .background(.white)
    .cornerRadius(10)
    .frame(width: 40, height: 40, alignment: .center)
    .padding()
        
        
        
        
        
        VStack(alignment: HorizontalAlignment.leading){
            
            if userInfor.full_name?.count ?? 0 > 0
            {
                Text(userInfor.full_name ?? "")
                .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
            }else
            {
                Text("Hello ..!")
                .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
            }
            Text("My Profile")
                .font(.custom(CustomFontInter.Light, size: CustomFontSize.x_small))
                .foregroundColor(.gray)
            
        }
        
        
    Spacer()
        
        Button(action: {
            
            isTrueForProfile = true
            
                    }) {
           
                        Text("Edit")
                            .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                            .foregroundColor(ThemeColor.pink)
                       
                          
                    }
                    .frame(width: 40, height: 40, alignment: .trailing)
                    .padding()
        NavigationLink("",destination: ProfileView(),isActive: $isTrueForProfile)
        .isDetailLink(false)
      
        
    }
    .background(Color("color_setting_tab"))
    //.shadow(radius: 4)
    .cornerRadius(18)
    .frame(width: UIScreen.main.bounds.width-70, height: 50, alignment: .center)
    .padding(.top,20)
    
    //end of profile
    
    ScrollView{
    
    HStack{
        
        SettingTab.init(title: "About", colorSelected: "color_selected", imgName: "icon_about")
        
            .onTapGesture {
                isTrueForABout = true
            }
        
            NavigationLink("",destination: AboutScreen(),isActive: $isTrueForABout)
            .isDetailLink(false)
        
            Spacer()
        
        SettingTab.init(title: "Contact Us", colorSelected: "color_blue", imgName: "icon_about")
            .onTapGesture {
                isTrueForContactUs = true
            }
        
            NavigationLink("",destination: ContactUsScreen(txtmment: ""),isActive: $isTrueForContactUs)
            .isDetailLink(false)
 
    }
   // .background(Color("color_setting_tab"))
    .frame(width: UIScreen.main.bounds.width-70, height: 60, alignment: .center)
    .padding(.top,20)
    
    //About and Contact us
    
    HStack{
        
        SettingTab.init(title: "Subscription", colorSelected: "color_pink", imgName: "icon_subscription")
            .onTapGesture {
                isTrueForSubscription = true
            }
        NavigationLink("",destination: SubscriptionScreen(),isActive: $isTrueForSubscription)
        .isDetailLink(true)
            Spacer()
        
        SettingTab.init(title: "Interest tags", colorSelected: "color_blue", imgName: "Tag")
            .onTapGesture {
                isTrueForInteresttag = true
            }
        NavigationLink("",destination: IntrstTagSetting(),isActive: $isTrueForInteresttag)
        .isDetailLink(false)
           // .cornerRadius(18)
 
    }
   // .background(Color("color_setting_tab"))
    .frame(width: UIScreen.main.bounds.width-70, height: 60, alignment: .center)
    .padding(.top,20)
    
    
    HStack{
        
        SettingTab.init(title: "Delete Account", colorSelected: "color_pink", imgName: "Delete")
            .onTapGesture {
                showNotDelete = true
            }
            Spacer()
        
        SettingTab.init(title: "Priacy Plolicy", colorSelected: "color_selected", imgName: "privacy")
 
           // .cornerRadius(18)
 
    }
   // .background(Color("color_setting_tab"))
    .frame(width: UIScreen.main.bounds.width-70, height: 60, alignment: .center)
    .padding(.top,20)
    
    
    HStack{
        
        SettingTab.init(title: "Terms & Condition", colorSelected: "color_blue", imgName: "Terms")
        
            Spacer()
        
        SettingTab.init(title: "Community", colorSelected: "color_pink", imgName: "community")
            .onTapGesture {
                openURL(URL(string: "https://drive.google.com/drive/folders/1a5QGjNuMC8ymBiq4-p5Zi22NgR3IM8AY")!)
            }
           // .cornerRadius(18)
 
    }
   // .background(Color("color_setting_tab"))
    .frame(width: UIScreen.main.bounds.width-70, height: 60, alignment: .center)
    .padding(.top,20)
    
    HStack{
        
        SettingTab.init(title: "Resources", colorSelected: "color_selected", imgName: "resources")
            .onTapGesture {
                openURL(URL(string: "https://lmfnetwork.medium.com")!)
            }
   
            Spacer()
        
        SettingTab.init(title: "ED&I Services", colorSelected: "color_blue", imgName: "ed")
            .onTapGesture {
                openURL(URL(string: "https://drive.google.com/drive/folders/16KneLv0BXWteVALOxDKrrmvhqOdCmcfb")!)
            }
    
           // .cornerRadius(18)
 
    }
   // .background(Color("color_setting_tab"))
    .frame(width: UIScreen.main.bounds.width-70, height: 60, alignment: .center)
    .padding(.top,20)
    
    HStack{
        
        SettingTab.init(title: "Research", colorSelected: "color_pink", imgName: "research")
            .onTapGesture {
                openURL(URL(string: "https://drive.google.com/drive/folders/1a5QGjNuMC8ymBiq4-p5Zi22NgR3IM8AY")!)
            }
    
            Spacer()
        
        SettingTab.init(title: "Blog", colorSelected: "color_selected", imgName: "blog")
            .onTapGesture {
                openURL(URL(string: "https://lmfnetwork.medium.com")!)
            }
    
           // .cornerRadius(18)
 
    }
   // .background(Color("color_setting_tab"))
    .frame(width: UIScreen.main.bounds.width-70, height: 60, alignment: .center)
    .padding(.top,20)
    
    }
    
    
    Spacer()
            
       
    ZStack{
       
        Capsule()
            .fill(ThemeColor.pink)
            .frame(width: UIScreen.main.bounds.width*0.75, height: 40, alignment: .center)
            
        
        Capsule()
            .fill(.white)
            .frame(width: UIScreen.main.bounds.width*0.74, height: 38, alignment: .center)
            
        
        
            Text("Logout")
            .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
    }
    .padding(.bottom)
    .onTapGesture {
        dataToTraverse.subStatus = false
        dataToTraverse.subType = ""
        dataToTraverse.onTimeShow = true
        isHomeViewActive = false
        isLoggedIn = false
    }
 
   
    
    
                    
                    
}
.background(.white)
//.shadow(radius: 4)
.cornerRadius(18)
.frame(width: UIScreen.main.bounds.width-40, height: UIScreen.main.bounds.height*0.80, alignment: .center)
             
}
.background(.white)
//.shadow(radius: 4)
.cornerRadius(18)
.frame(width: UIScreen.main.bounds.width-40, height: UIScreen.main.bounds.height*0.80, alignment: .center)

           // Spacer()
    
    
    
          
        }
        
        .onAppear(){
          
        }
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
        .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height, alignment: .center)
        // .ignoresSafeArea()
        .background(ThemeColor.background)
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
       // .navigationBarItems(leading: btnBack)
        
        .overlay {
            if showNotDelete{
            
            VStack{
                
                Spacer()
                
                VStack{
                    
                    Text("")
                        .foregroundColor(.black)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.small))
                        .padding(.top,5)
                    
                    Text("Are you Sure,it will delete all your information and all the details of your account from the Careership.If you are a subscribed user that subscription will be lost.")
                        .foregroundColor(.black)
                        .lineLimit(8)
                        .minimumScaleFactor(0.5)
                        .multilineTextAlignment(.center)
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.small))
                        .frame(width: UIScreen.main.bounds.width-80)
                        .padding(.top,5)
                    Spacer()
                    HStack{
                        
                        ZStack{
                            
                            Capsule()
                                .fill(Color("color_blue"))
                               // .foregroundColor(ThemeColor.pink)
                                .padding(.vertical,10)
                                .padding(.trailing,10)
                            Text("Cancel")
                                .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                                .foregroundColor(.white)
                            
                        }
                        .frame(width: UIScreen.main.bounds.width*0.40, height: 60, alignment: .trailing)
                        .onTapGesture {
                          showNotDelete = false
                        }
                        
                        
                        ZStack{
                            
                            Capsule()
                                .fill(ThemeColor.pink)
                               // .foregroundColor(ThemeColor.pink)
                                .padding(.vertical,10)
                                .padding(.trailing,10)
                            Text("Delete")
                                .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                                .foregroundColor(.white)
                            
                        }
                        .frame(width: UIScreen.main.bounds.width*0.40, height: 60, alignment: .trailing)
                        .onTapGesture {
                            viewModel.deleteAccount(emailID: "", dscrptn: "")
                        }
                       
                       // .background(ThemeColor.pink)
                    }
                    
                    //.background(.black)
                  
                  
                    
                    
                  
                }
                .frame(width: UIScreen.main.bounds.width-50, height: UIScreen.main.bounds.width-200, alignment: .center)
                .background(.white)
                .cornerRadius(18)
                .shadow(radius: 5)
                Spacer()
                
            }
        .frame(width: UIScreen.main.bounds.width, height:  UIScreen.main.bounds.height, alignment: .center)
        .background(Color("BackgroundMain-blurr"))
        
            }
        }
        .alert(isPresented: $viewModel.showAlert)
        {
            Alert(title: Text(viewModel.alertTxt))
        }
    }
        
    }
  
    @StateObject var viewModel = settingViewModel()
    @State var showNotDelete = false
    
}


struct SettingHome_Previews: PreviewProvider {
    static var previews: some View {
        SettingHome()
    }
}


import Combine

extension SettingHome{
    
    
    @MainActor class settingViewModel: ObservableObject {
       
       
        private var cancellables = Set<AnyCancellable>()
        
        @Published var currentUser = userProfielModel.init(status: "", statusCode: 0, message: "", data: nil, error: nil, userInterestTags: nil)
        
        @Published var showProgress = false
        @Published var showAlert = false
        @Published var alertTxt = ""
        @Published var hasData = false
        @Published var isActiveForCourseDetail = false

       
        @Published var name = ""
        @Published var email = ""
        @Published var phNumber = ""
        
        @AppStorage("homeScreen") var isHomeViewActive:Bool = false
        @AppStorage("auth_token") var appAuthToken = ""
        @AppStorage("user_info") var appStorageUserInfo = Data()
        
        
        func deleteAccount(emailID:String,dscrptn:String){
            
            self.showProgress = true
            
          //  var paramDoc = ["d":"d","d":"s"]

            
            NetworkManager.shared.getDataWithAuth(endpoint: .deleteAccount, params: "", type: genericModel.self)
                .sink { completion in
                    
                    self.showProgress = false
                    
                    switch completion {
                    case .failure(let err as ResponseError):
                        self.showAlert = true
                        self.alertTxt = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                        print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                    case .finished:
                       
                       // self.showAlert = true
                       // self.alertTxt = "Finished with Success"
                        print("Finished")
                    case .failure(let eror):
                        self.showAlert = true
                        self.alertTxt = "Error:\(eror.localizedDescription)"
                        print("Error:\(eror.localizedDescription)")
                    }
                    
                }
            
                receiveValue: { [weak self] modelValue in
                  
                    
                    
                       let valModel = modelValue as genericModel
                   
                    self!.hasData = true
               
                    self!.isHomeViewActive = false
                    //guard let modelData = try? JSONEncoder().encode(valModel) else { return }
                    //self?.appStorageUserInfo = modelData
                    //self?.appAuthToken = valModel.data?.authentication ?? ""
            
                  //  self!.currentValue = valModel
                    
                    
                   
                         
                   
                         
                     
                    
                   
                }
                .store(in: &cancellables)

        }
        
    }
        
       
}

