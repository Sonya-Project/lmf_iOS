//
//  EventList.swift
//  CareershipUX
//
//  Created by Apple on 17/09/2022.
//

import SwiftUI

struct EventList: View {
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
   
    let layoutCourse = [
       
        GridItem(.fixed(UIScreen.main.bounds.width-20))
    ]
    var btnBack = CustomBackButton()
    @StateObject var viewModel = EventLViewModel()
    @State var name = ""
    @State var email = ""
    @State var phNumber = ""
    @State var searchTxt = ""
   @State var goToEventDetail = false
    
    @State var locationS: String = ""
   
    
    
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
                    
                    Text("Events")
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                        .frame(width: UIScreen.main.bounds.width-100, alignment: .center)
                        .offset(x:-10)
                    
                    Text("")
                }
                .frame(width: UIScreen.main.bounds.width, height:30, alignment: .leading)
                
            }//:End of top lines and back button
            
            CustomTextFIeldWithImage.init(titleText: "Search", descriptionText: $searchTxt, locationS: $locationS, didFinis: {
                viewModel.getPlaylistItem(parSearch: searchTxt)
            })
               
          
            
            ScrollView{
           
                if (viewModel.hasData)
                {
                            LazyVGrid.init(columns: layoutCourse,spacing: 10){
                                
                                ForEach(viewModel.currentUser.data?.events ?? [UpcomingEvent](),id:\.self){
                                 
                                    
                                    
                                        valO in
                                        
                                        let valItem:UpcomingEvent = valO
                                        
                                        EventItem(eventData: valItem, titleText: "hello")
                                         
                             
                                .onTapGesture {
                                    dataToTraverse.eventDetailObj = valItem
                                    goToEventDetail = true
                                        }
                                    
                                    
                                  
                                }
                              
                            }
                            .padding(.leading,10)
                    NavigationLink("",destination: EventDetailScreen(eventItem:  dataToTraverse.eventDetailObj),isActive:$goToEventDetail)
                        .isDetailLink(false)
                   
                            // .background(.white)
                        
//                        LazyVGrid.init(columns: layoutCategory, spacing: 5){
//                            ForEach(viewModel.currentUser.data?.interestBaseCourseList ?? [CourseObj](),id:\.self){
//                                item in
//
//                                let currentItem = item as CourseObj
//
//                                CategoryItem(titleText: currentItem.name ?? "", categoryObject: currentItem)
//
//                            }
//                        }
//                        .frame(width: UIScreen.main.bounds.width, alignment: .leading)
                        
                    
                   
                }
                
            }
           
            Spacer()
    
        }
        .onAppear(){
            
            viewModel.getPlaylistItem(parSearch: searchTxt)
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
            NavigationLink("",destination:CourseDetailScreen(),isActive: $viewModel.isActiveForCourseDetail)
            if (viewModel.showProgress)
            {
                ShadowedProgressViews()
            }
        }
        .alert(isPresented: $viewModel.showAlert)
        {
            Alert(title: Text(viewModel.alertTxt))
        }
        
    }
}

struct EventList_Previews: PreviewProvider {
    static var previews: some View {
        EventList()
    }
}
