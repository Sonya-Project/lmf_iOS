//
//  HomeScreen.swift
//  CareershipUX
//
//  Created by Apple on 04/08/2022.
//

import SwiftUI
import Foundation
import Combine
import SDWebImageSwiftUI

struct HomeScreen: View {
    
    
    @State private var currentIndex = 0
    @State private var userEmail = ""
    @AppStorage("homeScreen") var isHomeViewActive:Bool = false
  
    @StateObject private var viewModel = Home2ViewModel()
    @State var viewForAllCOurseList = false
    @State var viewAllCustomPlistCOurses = false
    @State var viewAllEvents = false
    @State var viewAllRecent = false
    @State var viewGenericCOurse = false
    @State var goToEventDetail = false
  @State var moveTOCOURSES = false
    @AppStorage("user_info") var appSotargeUserInfo : Data = Data()
    var userInfor = User()
    let data = Array(1...8).map{"Item \($0)"}
    let layoutCategory = [
        GridItem(.adaptive(minimum: 80))
    ]
    let layoutCourse = [
        GridItem(.adaptive(minimum: 160 ,maximum: 160))
    ]
    let layoutEvent = [
        GridItem(.adaptive(minimum: 160,maximum: 160))
    ]
    var btnBack = CustomBackButton()
    
    
  init(){
      
        guard let valFrom = try? JSONDecoder().decode(User.self, from: appSotargeUserInfo) else {return}
        
        userInfor = valFrom
        UITabBar.appearance().isHidden = false
      
    }
    
    
    var body: some View {
        NavigationView{
        VStack{
            //MARK: Background and top nav back icon
            ZStack{
                
                
                Image("upper_lines")
                    .scaledToFill()
                    .frame(width: UIScreen.main.bounds.width, height:30, alignment: .top)
                
                ZStack {
                    
                    
                    HStack{
                        if userInfor.full_name?.count ?? 0 > 1
                        {
                            Text("Hi, \(userInfor.full_name ?? "")")
                                .foregroundColor(.black)
                                .lineLimit(2)
                                .multilineTextAlignment(.leading)
                                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                                .padding(.top)
                        }
                        else
                        {
                            Text("Hello !")
                                .foregroundColor(.black)
                                .lineLimit(2)
                                .multilineTextAlignment(.leading)
                                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                                .padding(.top)
                        }
                        
                        
                        Spacer()
                        
                        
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
                        }// Activity Indicator
                        .transition(.fade(duration: 0.5))
                        .scaledToFill()
                        .frame(width: 35, height: 35)
                        .clipShape(Circle())
                        
                            .cornerRadius(4)
                            .shadow(radius: 2)
//                            .onTapGesture {
//                                isHomeViewActive = false
//
//                            }
                        
                    }
                    
                }
                .offset( y: 35)
                .frame(width: UIScreen.main.bounds.width-UIUXMargin.regular,alignment: .center)
                
                
                
                
            }//:End of top lines and back button
            .ignoresSafeArea()
            
            ScrollView{
                
                
                Group{
                    //MARK: - Search area
                    
                    Text("Find your Favorite Online Course")
                        .font(.custom(CustomFontInter.Medium, size: CustomFontSize.x_large))
                        .multilineTextAlignment(.leading)
                        .frame(width: UIScreen.main.bounds.width-UIUXMargin.regular,alignment: .leading)
                    
                    HStack{
                        CustomRectangleTextField(titleText: "Find course", descriptionText: $userEmail)
                        Spacer()
                        ZStack{
                            Rectangle()
                                .cornerRadius(8)
                                .shadow(color: Color("color_shadow"),radius: 5)
                                .foregroundColor(ThemeColor.pink)
                            
                            Image("icon_search")
                                .resizable()
                                .scaledToFill()
                                .padding()
                            
                        }
                        .frame(width: UIUXHeight.regular, height: UIUXHeight.regular, alignment: .center)
                       
                        
                        
                    }
                    .frame(width: UIScreen.main.bounds.width-UIUXMargin.regular,alignment: .center)
                    .onTapGesture {
                      
                          viewGenericCOurse = true
                        
                       
                    }
                    NavigationLink("",destination:GenericCOurseListing(),isActive: $viewGenericCOurse)
                        .isDetailLink(false)
                    
                    
                }
                
                //MARK: Category Section
                
                if (viewModel.hasCategories)
                {
                    VStack{
                        
                        HStack{
                            
                            Text("Course Categories")
                                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
                                .multilineTextAlignment(.leading)
                            
                            Spacer()
                            
                            HStack{
                                
                                Text("See all")
                                    .foregroundColor(Color("color_text_gray"))
                                    .font(.custom(CustomFontInter.Medium, size: CustomFontSize.small))
                                    .multilineTextAlignment(.center)
                                
                                Image("icon_see_all")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 15, height: 12, alignment: .center)
                                    .offset(y: -1.5)
                            }
                            .onTapGesture {
                                viewModel.isActiveForCatList = true
                            }
                            NavigationLink("",destination:CategoryListScreen(),isActive: $viewModel.isActiveForCatList)
                                .isDetailLink(false)
                            
                        }
                        .frame(width: UIScreen.main.bounds.width-UIUXMargin.regular,alignment: .center)
                        .padding(.top)
                        .onTapGesture {
                            
                        }
                        
                        LazyVGrid.init(columns: layoutCategory, spacing: 5){
                            ForEach(viewModel.currentUser.data?.categories ?? [Category](),id:\.self){
                                item in
                                
                                let currentItem = item as Category
                                
                                CategoryItem(titleText: currentItem.name ?? "", categoryObject: currentItem)
                                    .onTapGesture {
                                        dataToTraverse.currentCatId = (currentItem.id ?? 0).description
                                            moveTOCOURSES = true
                                    }
                                
                            }
                        }
                        .frame(width: UIScreen.main.bounds.width, alignment: .leading)
                        NavigationLink("",destination:CategoryCOurseList(),isActive:$moveTOCOURSES)
                        
                    }
                }
                
                
                
                //MARK: - Interest Courses
                
                if (viewModel.hasIntrCourses)
                {
                    VStack{
                        
                        HStack{
                            
                            Text("Suggested Courses")
                                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
                                .multilineTextAlignment(.leading)
                            
                            Spacer()
                            
                            HStack{
                                
                                Text("See all")
                                    .foregroundColor(Color("color_text_gray"))
                                    .font(.custom(CustomFontInter.Medium, size: CustomFontSize.small))
                                    .multilineTextAlignment(.center)
                                
                                Image("icon_see_all")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 15, height: 12, alignment: .center)
                                    .offset(y: -1.5)
                                
                            }
                           
                            
                        }
                        .frame(width: UIScreen.main.bounds.width-UIUXMargin.regular,alignment: .center)
                        .onTapGesture {
                            viewForAllCOurseList = true
                        }
                        NavigationLink("",destination:CourseListing(),isActive:$viewForAllCOurseList)
                        ScrollView(.horizontal){
                            LazyHGrid.init(rows: layoutCourse, spacing: 10){
                                
                                ForEach(viewModel.currentUser.data?.interestBaseCourseList ?? [CourseObj](),id:\.self){
                                    item in
                                    
                                    let valItem = item as CourseObj
                                    
                                    CourseItem.init(courseItem: valItem)
                                        .onTapGesture {
                                            viewModel.isActiveForCourseDetail = true
                                            dataToTraverse.courseObjFromList = valItem
                                        }
                                    
                                    NavigationLink("",destination:CourseDetailScreen(),isActive: $viewModel.isActiveForCourseDetail)
                                }
                            }
                            .frame(height: 190)
                            .padding(.leading,10)
                            // .background(.white)
                        }
                        // .background(.orange)
                        
                    }
                    .frame(height:210,alignment: .center)
                    // .background(.yellow)
                    
                }
                
                if (viewModel.hasCustomCourses)
                {
                    
                    ForEach(viewModel.currentUser.data?.customPlaylist ?? [[CourseObj]](),id:\.self)
                    {
                        currentCourseList in
                        
                        let currentValItem = currentCourseList as [CourseObj]
                        
                        let currentPlistID = (currentValItem[0].customPlaylistID ?? 0).description
                        
                        VStack(spacing:5){
                            
                            HStack{
                                if currentValItem.count > 0
                                {
                                    Text("\(currentValItem[0].customPlaylistName ?? "")")
                                        .font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
                                        .multilineTextAlignment(.leading)
                                }
                                else
                                {
                                    Text("Courses")
                                        .font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
                                        .multilineTextAlignment(.leading)
                                }
                                
                                
                                
                                Spacer()
                                
                                HStack{
                                    
                                    Text("See all")
                                        .foregroundColor(Color("color_text_gray"))
                                        .font(.custom(CustomFontInter.Medium, size: CustomFontSize.small))
                                        .multilineTextAlignment(.center)
                                    
                                    Image("icon_see_all")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 15, height: 12, alignment: .center)
                                        .offset(y: -1.5)
                                    
                                }
                                .onTapGesture {
                                    viewAllCustomPlistCOurses = true
                                }
                                    NavigationLink("",destination: CourseCustomPlist( plstID:currentPlistID),isActive:$viewAllCustomPlistCOurses)
                                    .isDetailLink(false)
                                
                            }
                           
                            .frame(width: UIScreen.main.bounds.width-UIUXMargin.regular,alignment: .center)
                            .padding(.top)
                          
                            
                            ScrollView(.horizontal){
                                
                    LazyHGrid.init(rows: layoutCourse, spacing: 10){
                        
                        ForEach(currentCourseList ?? [CourseObj](),id:\.self){
                            item in
                            
                            let valItem = item as CourseObj
                            
                            CourseItem.init(courseItem: valItem)
                                .onTapGesture {
                                    viewModel.isActiveForCourseDetail = true
                                    dataToTraverse.courseObjFromList = valItem
                                }
                            
                            NavigationLink("",destination:CourseDetailScreen(),isActive: $viewModel.isActiveForCourseDetail)
                                .isDetailLink(false)
                            
//                            NavigationLink("",destination:CourseDetailScreen(),isActive: $viewModel.isActiveForCourseDetail)
//
                                .alert(isPresented: $viewModel.showAlert) {
                                    Alert(title: Text(viewModel.alertTxt))
                                }
                            
                            
                        }
                        
                    }
                                .frame(height: 190)
                                .padding(.leading,10)
                                // .background(.white)
                                
                                
                            }
                            
                        }//End of VStack
                        .frame(height:210,alignment: .center)
                        // .background(.yellow)
                    }//End of LOOp
                }//End Of Condtion
                
                //MARK: - Events
                
                if (viewModel.hasEvents)
                {
                    VStack(spacing:5){
                        
                        HStack{
                            
                            Text("Events")
                                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
                                .multilineTextAlignment(.leading)
                            
                            Spacer()
                            
                            HStack{
                                
                                Text("See all")
                                    .foregroundColor(Color("color_text_gray"))
                                    .font(.custom(CustomFontInter.Medium, size: CustomFontSize.small))
                                    .multilineTextAlignment(.center)
                                
                                Image("icon_see_all")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 15, height: 12, alignment: .center)
                                    .offset(y: -1.5)
                                
                            }
                            .onTapGesture {
                                viewAllEvents = true
                            }
                NavigationLink("",destination: EventList(),isActive:$viewAllEvents)
                    .isDetailLink(false)
                            
                        }
                        .frame(width: UIScreen.main.bounds.width-UIUXMargin.regular,alignment: .center)
                        .padding(.bottom,5)
                        .onTapGesture {
                            
                        }
                        
                        
                        
                        TabView{
                            
                            ForEach(viewModel.currentUser.data?.upcomingEvents ?? [UpcomingEvent](),id:\.self)
                            {
                                valO in
                                
                                let valItem:UpcomingEvent = valO
                                
                                EventItem(eventData: valItem, titleText: "hello")
                                    .tabItem {
                                        
                                    }
                                    .task({
                                        currentIndex = 0
                                    })
                                    .onAppear()
                                    .onTapGesture {
                                        dataToTraverse.eventDetailObj = valItem
                                        goToEventDetail = true
                                    }
                               
                            }
                        }
                        .frame(width: UIScreen.main.bounds.width, height: 140, alignment: .center)
                        .shadow(color: Color("color_shadow"),radius: 5)
                        .tabViewStyle(.page(indexDisplayMode: .never))
                    }
                    .padding(.top)
                    NavigationLink("",destination: EventDetailScreen(eventItem:  dataToTraverse.eventDetailObj),isActive:$goToEventDetail)
                        .isDetailLink(false)
                    
                }
                
                //MARK: - Recently Joined
                
                if (viewModel.hasrecentJoined) {
                    
                    VStack(spacing:5){
                        
                        HStack{
                            
                            Text("Recently Joined")
                                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
                                .multilineTextAlignment(.leading)
                            
                            Spacer()
                            
                            HStack{
                                
                                Text("See all")
                                    .foregroundColor(Color("color_text_gray"))
                                    .font(.custom(CustomFontInter.Medium, size: CustomFontSize.small))
                                    .multilineTextAlignment(.center)
                                
                                Image("icon_see_all")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 15, height: 12, alignment: .center)
                                    .offset(y: -1.5)
                                
                            }
                            .onTapGesture {
                                viewAllRecent = true
                            }
                NavigationLink("",destination: RecentlyJoinedList(),isActive:$viewAllRecent)
                    .isDetailLink(false)
                            
                        }
                        .frame(width: UIScreen.main.bounds.width-UIUXMargin.regular,alignment: .center)
                        .padding(.top)
                        .onTapGesture {
                            
                        }
                        
                        ScrollView(.horizontal){
                            LazyHGrid.init(rows: layoutCourse, spacing: 10){
                                ForEach(viewModel.currentUser.data?.recentlyJoinedUser ?? [RecentlyJoinedUser](),id:\.self){
                                    item in
                                    
                                    let itemParsed = item as RecentlyJoinedUser
                                    RecentlyJoinedItem(recentItem: itemParsed)
                                    
                                }
                            }
                            .frame(height: 100)
                            .padding(.bottom)
                            .padding(.top)
                            .padding(.leading,10)
                            
                        }
                        
                    }
                    
                }
                
                //MARK: - Testimonials
                
                if (viewModel.hasTestimonials)
                {
                    
                    VStack(spacing:5){
                        
                        HStack{
                            
                            Text("Testimonials")
                                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
                                .multilineTextAlignment(.leading)
                            
                            Spacer()
                            
                        }
                        .frame(width: UIScreen.main.bounds.width-UIUXMargin.regular,alignment: .center)
                        .padding(.top)
                        .onTapGesture {
                            
                        }
                        
                        TabView{
                            ForEach(viewModel.currentUser.data?.testimonials ?? [TestimonialElement](),id:\.self)
                            {
                                valO in
                                
                                let val1 = valO as! TestimonialElement
                                
                                TestimonialItem(titleObj: val1)
                                    .tabItem {
                                        
                                    }
                                    .task({
                                        currentIndex = 0
                                    })
                                    .onAppear()
                            }
                            
                          
                            
                          
                            
                            
                        }
                        .frame(width: UIScreen.main.bounds.width, height: 180, alignment: .center)
                        .tabViewStyle(.page(indexDisplayMode: .never))
                        
                    }
                }
                
                Spacer()
            }
            Spacer()
            //:End of content screen ScrollView
         
        }
        .onAppear(){
          
            
            viewModel.getHomeData()
        }
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
  
        // .ignoresSafeArea()
        .background(ThemeColor.background)
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
        //.navigationBarItems(leading: btnBack)
        
        
        .overlay {
           
            if viewModel.showProgress{
                ShadowedProgressViews()
            }
            
            NavigationLink("",destination:SubscriptionScreen(),isActive: $viewModel.isNotSubscribed)
                    .isDetailLink(true)
            
            
        }
        }
        
    }
}


struct HomeScreen_Previews: PreviewProvider {
    static var previews: some View {
        HomeScreen()
    }
}



//MARK: - HOME VIEW DATA MODEL



extension HomeScreen{
    
    @MainActor class Home2ViewModel: ObservableObject {
        
        private var cancellables = Set<AnyCancellable>()
        @Published var currentUser = HomeList.init(status: "", statusCode: 0, message: nil, data: nil, error: nil)
        @Published var showProgress = false
        @Published var showAlert = false
        @Published var alertTxt = ""
        @Published var hasData = false
        @Published var isActiveForCourseDetail = false
        @Published var isActiveForlogin = false
        @AppStorage("homeScreen") var isHomeViewActive:Bool = false
        @AppStorage("auth_token") var appAuthToken = ""
        
        
        @Published var hasCategories = false
        @Published var hasIntrCourses = false
        @Published var hasCustomCourses = false
        @Published var hasEvents = false
        @Published var hasTestimonials = false
        @Published var hasrecentJoined = false
        
        @Published var isActiveForCatList = false
        @Published var isNotSubscribed = false
        
        
        @AppStorage("user_info") var appStorageUserInfo = Data()
        
        func getHomeData()
        {
            
            showProgress = true
            NetworkManager.shared.getDataWithAuth(endpoint: .getHomeData, params: nil, type: HomeList.self)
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
            
            let valModel = modelValue as HomeList
            
            guard let modelData = try? JSONEncoder().encode(valModel) else {return}
            
           
            dataToTraverse.subType = valModel.data?.subscriptionType ?? ""
            dataToTraverse.subStatus = valModel.data?.subscriptionStatus ?? false
         
            if dataToTraverse.subType == "trail"
            {
                if dataToTraverse.onTimeShow == true
                {
                    dataToTraverse.onTimeShow = false
                    self!.isNotSubscribed = true
                }
            }
            else
            if dataToTraverse.subStatus{
                
                
                dataToTraverse.onTimeShow = false
                self!.isNotSubscribed = false
                
                
                
            }else
            {
                
                if dataToTraverse.onTimeShow == true
                {
                    dataToTraverse.onTimeShow = false
                self!.isNotSubscribed = true
                }
            }
         
            
            
            if valModel.data?.categories?.count ?? 0 > 0
            {
                self!.hasCategories = true
            }
            if valModel.data?.interestBaseCourseList?.count ?? 0 > 0
            {
                self!.hasIntrCourses = true
            }
            if valModel.data?.customPlaylist?.count ?? 0 > 0
            {
                self!.hasCustomCourses = true
            }
            if valModel.data?.recentlyJoinedUser?.count ?? 0 > 0
            {
                self!.hasrecentJoined = true
            }
            if valModel.data?.upcomingEvents?.count ?? 0 > 0
            {
                self!.hasEvents = true
            }
            if valModel.data?.testimonials?.count ?? 0 > 0
            {
                self!.hasTestimonials = true
            }
//            if valModel.data?.role=="mentor"
//            {
//                dataToTraverse.currentRole = "mentor"
//            }
//            else if valModel.data?.role=="mentee"
//            {
//                dataToTraverse.currentRole = "mentee"
//            }
//            else
//            {
//                dataToTraverse.currentRole = ""
//            }
            
            self!.hasData = true
            self!.currentUser = valModel
            
        }
        .store(in: &cancellables)
        }
    }
}



// MARK: - HomeList
struct HomeList: Encodable, Decodable, Hashable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: DataClass?
    let error: JSONNull?
}

// MARK: - DataClass
struct DataClass: Encodable, Decodable, Hashable {
    let categories: [Category]?
    let interestBaseCourseList: [CourseObj]?
    let customPlaylist: [[CourseObj]]?
    let role:String?
    let subscriptionType:String?
    let subscriptionStatus:Bool?
    let upcomingEvents: [UpcomingEvent]?
    let recentlyJoinedUser: [RecentlyJoinedUser]?
    let blogs: [Blog]?
    let blogTitle: String?
    let podCasts: [Podcast]?
    let quotes: [Quote]?
    let testimonials : [TestimonialElement]?
}

// MARK: - Category
struct Category: Encodable, Decodable, Hashable {
    let id: Int?
    let name, image, status: String?
    let adminID: Int?
    let createdAt, updatedAt: String?
    
    enum CodingKeys: String, CodingKey {
        case id, name, image, status
        case adminID = "admin_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

// MARK: - List
struct CourseObj: Encodable, Decodable, Hashable {
    let customPlaylistID: Int?
    let customPlaylistName: String?
    let courseID: Int?
    let courseName, courseImage: String?
    let categoryID: Int?
    let categoryName, categoryImage: String?
    let interestTagID: Int?
    let courseRating:String?
    
    enum CodingKeys: String, CodingKey {
        case customPlaylistID = "custom_playlist_id"
        case customPlaylistName = "custom_playlist_name"
        case courseID = "course_id"
        case courseName = "course_name"
        case courseImage = "course_image"
        case categoryID = "category_id"
        case categoryName = "category_name"
        case categoryImage = "category_image"
        case interestTagID = "interest_tag_id"
        case courseRating = "course_rating"
    }
}

// MARK: - RecentlyJoinedUser
struct RecentlyJoinedUser: Encodable, Decodable, Hashable {
    let id: Int?
    let fullName, email: String?
    let phone, gender, nationality, image: String?
    let verificationStatus, status, createdAt, updatedAt: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case fullName = "full_name"
        case email, phone, gender, nationality, image
        case verificationStatus = "verification_status"
        case status
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

struct userDetailE: Encodable, Decodable, Hashable {
    
    let id:Int?
    let user_id:Int?
    let event_id:Int?
    let attending:String?
    let created_at:String?
    let updated_at:String?
    let user:userDetail?
}

// MARK: - UpcomingEvent
struct UpcomingEvent: Encodable, Decodable, Hashable {
    let id: Int?
    let name, upcomingEventDescription, startDate, endDate: String?
    let tagCategory, image: String?
    let adminID: Int?
    let meetingLink:String?
    let createdAt, updatedAt: String?
    let deletedAt: String?
    var eventRsvpUsers:[userDetailE]?
    var myRSVP:String?
    
    
    enum CodingKeys: String, CodingKey {
        case id, name
        case upcomingEventDescription = "description"
        case startDate = "start_date"
        case endDate = "end_date"
        case tagCategory = "tag_category"
        case image
        case adminID = "admin_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case deletedAt = "deleted_at"
        case eventRsvpUsers = "user_rsvp"
        case myRSVP = "myRSVP"
        case meetingLink = "meeting_link"
    }
}

// MARK: - Encode/decode helpers

class JSONNull: Codable, Hashable {
    
    public static func == (lhs: JSONNull, rhs: JSONNull) -> Bool {
        return true
    }
    
    public var hashValue: Int {
        return 0
    }
    
    public init() {}
    
    public required init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if !container.decodeNil() {
            throw DecodingError.typeMismatch(JSONNull.self, DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Wrong type for JSONNull"))
        }
    }
    
    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encodeNil()
    }
}


struct interestTagSelected: Encodable, Decodable, Hashable {
    var created_at:String?
    var id:Int?
    var interest_tag:interestTag?
    var interest_tag_id:Int?
    var updated_at:String?
    var user_id:Int?
}


struct interestTag:Encodable , Decodable , Hashable{
    
    var admin_id:Int?
    var created_at:String?
    var id:Int?
    var image:String?
    var name:Int?
    var status:Int?
    var updated_at:String?
    
}

struct TestimonialElement:Encodable , Decodable , Hashable{
    
    let id, userID, videoID: Int?
       let feedback, testimonialDescription: String?
       let rating: String?
       let createdAt, updatedAt: String?
       let user: UserTestimonial

       enum CodingKeys: String, CodingKey {
           case id
           case userID = "user_id"
           case videoID = "video_id"
           case feedback
           case testimonialDescription = "description"
           case rating
           case createdAt = "created_at"
           case updatedAt = "updated_at"
           case user
       }
}

struct UserTestimonial:Encodable , Decodable , Hashable{
    let id: Int?
       let fullName, email: String?
       let phone, gender, identifyHeritageEthnicity, currentlyDo: String?
       let countryOfJoining, industryExperience, thingYouSupport, nationality: String?
       let image: String?
       let passwordResetCode: String?
       let verificationStatus, status: String?
      // let role: Role?
       let createdAt, updatedAt: String?

       enum CodingKeys: String, CodingKey {
           case id
           case fullName = "full_name"
           case email, phone, gender
           case identifyHeritageEthnicity = "identify_heritage_ethnicity"
           case currentlyDo = "currently_do"
           case countryOfJoining = "country_of_joining"
           case industryExperience = "industry_experience"
           case thingYouSupport = "thing_you_support"
           case nationality, image
           case passwordResetCode = "password_reset_code"
           case verificationStatus = "verification_status"
           case status
           case createdAt = "created_at"
           case updatedAt = "updated_at"
       }
}
