//
//  EventDetailScreen.swift
//  CareershipUX
//
//  Created by Apple on 12/09/2022.
//

import SwiftUI
import SDWebImageSwiftUI

struct EventDetailScreen: View {
    
    @Environment(\.openURL) var openURL
    
    let layoutCourse = [
       
        GridItem(.flexible()
                
                ),
        GridItem(.flexible()
                
                ),
        GridItem(.flexible()
                
                )
    ]
    
    var eventItem : UpcomingEvent
    
    @StateObject var viewModel = EventDetailViewModel()
    @State var currentState="first"
    @State var isTrueForMentor = false
    @State var isTrueForMentee = false
    var arrS = [1,2,3,4,5,67,88,9,0,0,8,65,4,3,34]
  
    
    
   
    
    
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
                        
                        Text("Event Details")
                            .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                            .frame(width: UIScreen.main.bounds.width-100, alignment: .center)
                            .offset(x:-10)
                        
                        Text("")
                    }
                    .frame(width: UIScreen.main.bounds.width, height:30, alignment: .leading)
                    
                }
            
            
            ScrollView{
                WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\( eventItem.image ?? "")"))
               // Supports options and context, like `.delayPlaceholder` to show placeholder only when error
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
                   Rectangle().foregroundColor(.black)
               }// Activity Indicator
               .transition(.fade(duration: 0.5))
               .padding(.top)
               .frame(height: 200, alignment: .top)
               .scaledToFill()
              
            VStack{
                Text(eventItem.name ?? "")
                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
                .multilineTextAlignment(.leading)
                .frame(width: UIScreen.main.bounds.width-30, alignment: .leading)
                .padding(.bottom,5)
                
//            Text("Location")
//                    .foregroundColor(Color("color_text_gray"))
//                   // .lineLimit(1)
//                    .multilineTextAlignment(.leading)
//                    .font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
//                    .frame(width: UIScreen.main.bounds.width-30, alignment: .leading)
//
//
//            Text("MryLandTX")
//                .foregroundColor(.black)
//                .lineLimit(2)
//                .multilineTextAlignment(.leading)
//                .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
//                .frame(width: UIScreen.main.bounds.width-30, alignment: .leading)
//                .padding(.bottom,5)
          
                Text("Time & Date")
                        .foregroundColor(Color("color_text_gray"))
                       // .lineLimit(1)
                        .multilineTextAlignment(.leading)
                        .font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
                        .frame(width: UIScreen.main.bounds.width-30, alignment: .leading)


               // Text("\(convertDateToDate(valIn:eventItem.endDate ?? "" ))  \(convertDateToTime(valIn:eventItem.endDate ?? "" ))")
                   // .foregroundColor(.black)
                  //  .lineLimit(2)
                  //  .multilineTextAlignment(.leading)
                  //  .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                  //  .frame(width: UIScreen.main.bounds.width-30, alignment: .leading)
                 //   .padding(.bottom,5)
                
                if  (eventItem.myRSVP=="yes" || viewModel.hasData){
                    VStack{
                Text("Link To Join")
                        .foregroundColor(.black)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                        .frame(width: UIScreen.main.bounds.width-30, alignment: .leading)
                        .padding(.bottom,5)
                    
                Text( eventItem.meetingLink ?? "")
                        .foregroundColor(.black)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                        .frame(width: UIScreen.main.bounds.width-30, alignment: .leading)
                        .padding(.bottom,5)
                       
                    }
                    .onTapGesture {
                        openURL(URL(string:  eventItem.meetingLink ?? "")!)
                    }
                }
                VStack {
                    Text("Start Date:")
                        .font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
                        .multilineTextAlignment(.leading)
                        .frame(width: UIScreen.main.bounds.width-30, alignment: .leading)
                        .padding(.bottom,5)
                    Text(eventItem.startDate ?? "")
                        .foregroundColor(.black)
                        .multilineTextAlignment(.leading)
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                        .frame(width: UIScreen.main.bounds.width-30, alignment: .leading)
                        .padding(.bottom,5)
                }
                VStack {
                    Text("End Date:")
                        .font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
                        .multilineTextAlignment(.leading)
                        .frame(width: UIScreen.main.bounds.width-30, alignment: .leading)
                        .padding(.bottom,5)
                    Text(eventItem.endDate ?? "")
                        .foregroundColor(.black)
                        .multilineTextAlignment(.leading)
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                        .frame(width: UIScreen.main.bounds.width-30, alignment: .leading)
                        .padding(.bottom,5)
                }
                
                Text("Details")
                    .font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
                    .multilineTextAlignment(.leading)
                    .frame(width: UIScreen.main.bounds.width-30, alignment: .leading)
                    .padding(.bottom,5)
                
                LongText(eventItem.upcomingEventDescription ?? "",5)
                    .foregroundColor(.black)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                    .frame(width: UIScreen.main.bounds.width-30, alignment: .leading)
                    .padding(.bottom,5)
                
                
                Text("Attendies(\(eventItem.eventRsvpUsers?.count ?? 0))")
                    .font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
                    .multilineTextAlignment(.leading)
                    .frame(width: UIScreen.main.bounds.width-30, alignment: .leading)
                    .padding(.bottom,5)
                
                LazyVGrid.init(columns: layoutCourse,spacing: 10){
                    
                    ForEach(eventItem.eventRsvpUsers ?? [userDetailE](),id:\.self){
                                                 valO in
                            
                        let valItem:userDetailE = valO
                            
                        RecentlyListItem(recentItem: valItem.user!)
                 
                    }
                  
                }
                .padding(.leading,10)
               
            
                
                
            }
            
            }
           
            Spacer()
            
            if viewModel.hasData{
                
                    VStack{
                  
                        
                        ZStack{
                            
                            Capsule()
                                .fill(ThemeColor.pink)
                                //.foregroundColor(ThemeColor.pink)
                                .padding(.vertical,10)
                                .padding(.trailing,10)
                          
                            Text("Event Joined")
                                .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                                .foregroundColor(.white)
                            
                        }
                       
                        .frame(width: UIScreen.main.bounds.width*0.95, height: 70, alignment: .trailing)
                    
                         
                    }
            }
            else
            {
                
                    VStack{
                  
                        
                       
                        
                        if eventItem.myRSVP == "yes"
                        {
                            ZStack{
                                
                                Capsule()
                                    .fill(ThemeColor.pink)
                                    //.foregroundColor(ThemeColor.pink)
                                    .padding(.vertical,10)
                                    .padding(.trailing,10)
                               
                                Text("Event Joined")
                                    .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                                    .foregroundColor(.white)
                                
                                
                            }
                           
                            .frame(width: UIScreen.main.bounds.width*0.95, height: 70, alignment: .trailing)
                        }
                        else
                        {
                            ZStack{
                                
                                Capsule()
                                    .fill(ThemeColor.pink)
                                    //.foregroundColor(ThemeColor.pink)
                                    .padding(.vertical,10)
                                    .padding(.trailing,10)
                               
                                Text("Join Event")
                                    .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                                    .foregroundColor(.white)
                                
                                
                            }
                            .onTapGesture {
                                viewModel.joinEvent(event_id: (eventItem.id ?? 0).description)
                            }
                            .frame(width: UIScreen.main.bounds.width*0.95, height: 70, alignment: .trailing)
                        }
                      //  .onReceive(viewModel.didSendRequest) { _ in
                                   // presentationMode.wrappedValue.dismiss()
                            
                           
                          //
                         //       }
                       // NavigationLink("",destination:MentoringFormABout2( goToNext: $goToNext),isActive: $goToNext)
                         
                    }
            }
          
        }
        .onAppear(){
         
         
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
    
    func convertDateToDate(valIn:String)->String{
        
        let formatter = DateFormatter()
        // initially set the format based on your datepicker date / server String
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"

        let myString = valIn // string purpose I add here
        // convert your string to date
        let yourDate = formatter.date(from: myString)
        
        //then again set the date format whhich type of output you need
        formatter.dateFormat = "dd-MMM-yyyy"
        // again convert your date to string
        let myStringDate = formatter.string(from: yourDate!)

        return myStringDate
    }
    
    func convertDateToTime(valIn:String)->String{
        
        let formatter = DateFormatter()
        // initially set the format based on your datepicker date / server String
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"

        let myString = valIn // string purpose I add here
        // convert your string to date
        let yourDate = formatter.date(from: myString)
        //then again set the date format whhich type of output you need
        formatter.dateFormat = "HH:mm a"
        // again convert your date to string
        let myStringDate = formatter.string(from: yourDate!)

        return myStringDate
    }
    
  
}

//struct EventDetailScreen_Previews: PreviewProvider {
//    static var previews: some View {
//        EventDetailScreen(eventItem: UpcomingEvent.init(id: 0, name: "", upcomingEventDescription: "", startDate: "", endDate: "", tagCategory: "", image: "", adminID: 0, meetingLink: "", createdAt: "", updatedAt: "", deletedAt: ""))
//    }
//}
