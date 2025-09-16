//
//  ActivitiesHoem.swift
//  CareershipUX
//
//  Created by Apple on 11/09/2022.
//

import SwiftUI

struct ActivitiesHoem: View {
    
    let layoutCategory = [
        GridItem(.adaptive(minimum: 220 ,maximum: 220))
    ]
    
    @StateObject var viewModel = ActivityViewModel()
    @State var currentState="first"
    @State var isTrueForMentor = false
    @State var isTrueForMentee = false
    @State var goToEventDetail = false
    var arrS = [1,2,3,4,5,67,88,9,0,0,8,65,4,3,34]
  
    init(){
        // UITabBar.appearance().isHidden = true
    }
    
    
    var body: some View {
        NavigationView{
        VStack{
           
            NavTitleWithoutBack.init(currentTitle: Binding.constant("Activities"))
            
           if true
            {
                VStack{
                    
                    HStack{
                        
                        Text("My Courses")
                            .font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
                            .multilineTextAlignment(.leading)
                        
                        Spacer()
                        
                    
                        
                    }
                    .frame(width: UIScreen.main.bounds.width-UIUXMargin.regular,alignment: .center)
                    .padding(.top)
                    
                    .onTapGesture {
                        
                    }
                    
                    ScrollView(.horizontal){
                        if viewModel.hasCustomCourses{
                        
                        LazyHGrid.init(rows: layoutCategory, spacing: 10){
                            
                            ForEach(viewModel.currentUser.data?.courses ?? [DataCourse](),id:\.self){
                                item in
                                
                                let valItem:DataCourse = item
                                
                                
                                let courseOb = CourseObj.init(customPlaylistID: 0, customPlaylistName: "", courseID: valItem.courseID ?? 0, courseName: valItem.course?.name ?? "", courseImage: valItem.course?.image ?? "", categoryID: valItem.categoryID ?? 0, categoryName:"", categoryImage: "", interestTagID: 0, courseRating: valItem.course?.rating ?? "0")
                                AcrtivitieViewCourse.init(courseItem: courseOb, courseProgress: valItem.courseProgress!)
                                    .onTapGesture {
                                        viewModel.isActiveForCourseDetail = true
                                        dataToTraverse.courseObjFromList = courseOb
                                    }
                                
                                NavigationLink("",destination:CourseDetailScreen(),isActive: $viewModel.isActiveForCourseDetail)
                                    .isDetailLink(false)
                            }
                        }
                        .frame(height: 220)
                        .padding(.leading,10)
                        // .background(.white)
                    }
                }
                    // .background(.orange)
                    
                }
                .frame(height:210,alignment: .center)
                // .background(.yellow)
            }
            
            if true
            {
                VStack(spacing:5){
                    
                    HStack{
                        
                        Text("Events Joined By You")
                            .font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
                            .multilineTextAlignment(.leading)
                        
                        Spacer()
                        
                     
                        
                    }
                    .frame(width: UIScreen.main.bounds.width-UIUXMargin.regular,alignment: .center)
                    .padding(.top,15)
                    .padding(.bottom,5)
                    .onTapGesture {
                        
                    }
                    ScrollView{
                        
                        if viewModel.hasEvents{
                        
        ForEach(viewModel.currentUser.data?.myEvents ?? [MyEvent](),id:\.self)
            {
                valO in
                
                let eventItem:MyEvent = valO
                
                let valItem:UpcomingEvent = UpcomingEvent.init(id: eventItem.id ?? 0, name: eventItem.event?.name ?? "", upcomingEventDescription: eventItem.event?.upcomingEventDescription ?? "", startDate: eventItem.event?.startDate ?? "", endDate: eventItem.event?.endDate ?? "", tagCategory: "", image: eventItem.event?.image ?? "", adminID: 0, meetingLink: eventItem.event?.meetingLink ?? "", createdAt: "", updatedAt: "", deletedAt: "",eventRsvpUsers: eventItem.userRsvp,myRSVP: "yes")
                
            EventItem(eventData: valItem, titleText: "hello")
                    .onTapGesture {
                        dataToTraverse.eventDetailObj = valItem
                        goToEventDetail = true
                    }
                
            }
                            NavigationLink("",destination: EventDetailScreen(eventItem:  dataToTraverse.eventDetailObj),isActive:$goToEventDetail)
                                .isDetailLink(false)
                            
                                            }
                            }
                   
            }
            .padding(.top)
                
                
            }
            
            
          
            
            
            
          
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
       // .navigationBarItems(leading: btnBack)
        
        .overlay {
           if viewModel.showProgress{
                ShadowedProgressViews()
            }
        }
        .alert(isPresented: $viewModel.showAlert)
        {
            Alert(title: Text(viewModel.alertTxt))
        }
    }
        
    }
  
}

struct ActivitiesHoem_Previews: PreviewProvider {
    static var previews: some View {
        ActivitiesHoem()
    }
}
