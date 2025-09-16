//
//  BottomBar.swift
//  CareershipUX
//
//  Created by Apple on 17/08/2022.
//


import SwiftUI

struct BottomBar:View {
    
    
    @State var currentSelection = 0

    init(){
        UITabBar.appearance().unselectedItemTintColor = .gray
        UITabBar.appearance().isHidden = false
        UITabBar.appearance().backgroundColor = UIColor.init(named: "color_tabbar")
        UINavigationBar.appearance().isHidden = true
    }
    
    var body: some View{
        
TabView(selection: $currentSelection) {
    
    
   
        HomeScreen()
    //SubscriptionScreen()
    
        // .badge(2)
        .tabItem {
        VStack{
        if currentSelection == 0
        {
        Image("Home_S")
        }
        else
        {
        Image("Home_N")
        }


        Text("Home")

        .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
        }
        // Label("Home", image:"Home_N")
        }
        .onAppear(){
        currentSelection = 0
        }
        .tag(0)
       
    
//        NavigationView{
//
//        // CourseDetailScreen(courseObjFromList: Binding.constant(CourseObj.init(customPlaylistID: 0, customPlaylistName: "", courseID: 0, courseName: "Test Name As", courseImage: "", categoryID: 0, categoryName: "", categoryImage: "", interestTagID: 0)))
//
//        QuizQuestionsScreen()
//        }
        ConnectHome()
        .tabItem {
            VStack{
            if currentSelection == 1
            {
            Image("Connect_c")
                
            }
            else
            {
            Image("Connect")
            }


            Text("Connect")

            .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
            }
            // Label("Home", image:"Home_N")
            }
        .onAppear(){
        currentSelection = 1
        }
        .tag(1)
    
   // EventDetailScreen(eventItem: UpcomingEvent.init(id: 0, name: "lkdsfjskflsdkf", upcomingEventDescription: "skldjfaklfdlkfdklfjdklfj aldkfj dklfj sdklfsdjf ldks fjsdklf sdjklfsd jkfds fsdkl fdsjk lfsd jdskl fsdklfsdj fkls klsd dskl dslk sdkljf sdk dslk dsjkl", startDate: "", endDate: "", tagCategory: "", image: "", adminID: 0, createdAt: "", updatedAt: "", deletedAt: "", eventRsvpUsers: [userDetail.init(id: 0, full_name: "mathew haded", image: "sdsds"),userDetail.init(id: 0, full_name: "mathew haded", image: "sdsds"),userDetail.init(id: 0, full_name: "mathew haded", image: "sdsds"),userDetail.init(id: 0, full_name: "mathew haded", image: "sdsds"),userDetail.init(id: 0, full_name: "mathew haded", image: "sdsds")]))
   
        //
    SlackLink()
        .tabItem {
        VStack{
        if currentSelection == 2
        {
        Image("icon_tab_livec")
            
        }
        else
        {
        Image("icon_tab_live")
        }


        Text("Live Feeds")

        .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
        }
        // Label("Home", image:"Home_N")
        }
    .onAppear(){
    currentSelection = 2
    }
    .tag(2)
    
    ActivitiesHoem()
    .tabItem {
        VStack{
        if currentSelection == 3
        {
        Image("Activities_c")
            
        }
        else
        {
        Image("Activities")
        }


        Text("Activities")

        .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
        }
        // Label("Home", image:"Home_N")
        }
    .onAppear(){
    currentSelection = 3
    }
    .tag(3)
    
    SettingHome()
    .tabItem {
        VStack{
        if currentSelection == 4
        {
        Image("icon_tab_settingc")
            
        }
        else
        {
        Image("icon_tab_setting")
        }


        Text("Settings")

        .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
        }
        // Label("Home", image:"Home_N")
        }
    .onAppear(){
    currentSelection = 4
    }
    .tag(4)
    
   
}
.background(.clear)
.accentColor(.red)
.onAppear(){

}
       
    }
    
    
}


struct BottomBar_Previews:PreviewProvider{
    
  static var previews:some View{
        BottomBar()
         
    }
}
