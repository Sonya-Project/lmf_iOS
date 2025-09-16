//
//  RecentlyJoined.swift
//  CareershipUX
//
//  Created by Apple on 12/09/2022.
//

import SwiftUI
import SDWebImageSwiftUI

struct RecentlyJoinedEvent: View {
    
    var titleText:String
    
    var categoryObject : Category?
    
    var currentValue : Datum
  
    @State var goToDetail = false
    
    
//    @Binding var descriptionText:String
//    @FocusState private var textFieldIsFocused:Bool
//
    
    var body: some View {
        
 VStack{
        ZStack{
            Rectangle()
                .cornerRadius(18)
                .shadow(color: Color("color_shadow"),radius: 5)
                .foregroundColor(ThemeColor.background)
            
         
            Rectangle()
                .cornerRadius(18)
                .shadow(color: Color("color_shadow"),radius: 5)
                .foregroundColor(Color("background_text"))
            
            
//            Image("icon_category")
//                .resizable()
//                .scaledToFill()
//                .padding()
        
            
//            AsyncImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\(categoryObject.image ?? "")")){
//                     phase in
//                     if let image = phase.image {
//                         image
//                             .imageModifier()
//                             .padding()
//                     } else if phase.error != nil {
//                         Image(systemName: "ant.circle.fill").placeholderModifier()
//                             .padding()
//                     }else
//                     {
//                         Image(systemName: "photo.circle.fill").placeholderModifier()
//                             .padding()
//                     }
//                 }
//
            
            VStack{
//                WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\(currentValue.image ?? "")"))
//               // Supports options and context, like `.delayPlaceholder` to show placeholder only when error
//               .onSuccess { image, data, cacheType in
//                   // Success
//                   // Note: Data exist only when queried from disk cache or network. Use `.queryMemoryData` if you really need data
//               }
//               .resizable()
//            // Resizable like SwiftUI.Image, you must use this modifier or the view will use the image bitmap size
//               .placeholder(Image(systemName: "photo"))
//            // Placeholder Image
//               // Supports ViewBuilder as well
//               .placeholder {
//                   Rectangle().foregroundColor(.gray)
//               }
//               .indicator(.activity) // Activity Indicator
//               .transition(.fade(duration: 0.5))
//               .scaledToFit()
//               .clipShape(Circle())
//              // Fade Transition with duration
//               .padding(.top,5)
//               .shadow(color: Color("color_shadow"),radius: 5)
//               .frame(width:70, height:70)
//
                
//                Text(currentValue.fullName ?? "")
//                    .foregroundColor(.black)
//                    .lineLimit(2)
//                    .multilineTextAlignment(.leading)
//                    .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
//
//                HStack{
//                    Text(currentValue.industry ?? "")
//                        .foregroundColor(Color("color_text_gray"))
//                        .lineLimit(1)
//                        .padding(.horizontal,5)
//                        .minimumScaleFactor(0.5)
//                        .background(
//                                    RoundedRectangle(cornerRadius: 8)
//                                        .stroke(Color("color_mentor_skill"), lineWidth: 2)
//
//                                )
//                        .background(Color("color_mentor_skill"))
//                        .multilineTextAlignment(.leading)
//                        .font(.custom(CustomFontInter.Light, size: CustomFontSize.xxx_small))
//
//
//                }
        //        .frame(width: 100)
               
//
//
//                Text(currentValue.instructor ?? "")
//                    .foregroundColor(.black)
//                    .lineLimit(1)
//                    .multilineTextAlignment(.center)
//                    .font(.custom(CustomFontInter.Light, size: CustomFontSize.xx_small))
//                    .offset(y:2)
//
//                Text(currentValue.university ?? "")
//                    .foregroundColor(Color("color_blue"))
//                    .lineLimit(1)
//                    .multilineTextAlignment(.center)
//                    .font(.custom(CustomFontInter.Light, size: CustomFontSize.xx_small))
//                    .offset(y:2)
                
                    
            
            }
            
        }
        .frame(width:50, height: 50)
        
        }
        .onTapGesture {
            
            goToDetail = true
            
        }
        NavigationLink("",destination:MentorProfile(currentValue: currentValue,justSHowBottom: Binding.constant(true), currentBackStatus: $goToDetail),isActive: $goToDetail)
            .isDetailLink(false)
        
    }
}

struct RecentlyJoined_Previews: PreviewProvider {
    static var previews: some View {
        
        EventDetailScreen(eventItem: UpcomingEvent.init(id: 0, name: "lkdsfjskflsdkf", upcomingEventDescription: "skldjfaklfdlkfdklfjdklfj aldkfj dklfj sdklfsdjf ldks fjsdklf sdjklfsd jkfds fsdkl fdsjk lfsd jdskl fsdklfsdj fkls klsd dskl dslk sdkljf sdk dslk dsjkl", startDate: "", endDate: "24 th june 1988", tagCategory: "", image: "", adminID: 0, meetingLink: "", createdAt: "", updatedAt: "", deletedAt: "", eventRsvpUsers:nil))
       // RecentlyJoinedEvent.init(titleText: "", categoryObject: nil, currentValue: Datum.init( id: 0, fullName: "", email: "", ethnicity: "", identify: "", currentlyDo: "", country: "", linkedURL: "", industry: "", support: "", currentlyWork: "", programme: "", university: "", instructor: "", lastDate: "", duration: "", bio: "", mentoringGuide: "", termsCondition: "", image: "", status: "", userID: 0, createdAt: "", updatedAt: "", videos: nil))
    }
}
