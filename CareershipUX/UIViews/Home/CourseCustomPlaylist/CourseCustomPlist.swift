//
//  CourseCustomPlist.swift
//  CareershipUX
//
//  Created by Apple on 17/09/2022.
//

import SwiftUI

struct CourseCustomPlist: View {
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    let layoutCategory = [
        GridItem(.flexible()
                
                ),
        GridItem(.flexible()
                
                )
    ]
    let layoutCourse = [
        GridItem(.adaptive(minimum: 160 ,maximum: 160)),
        GridItem(.adaptive(minimum: 160 ,maximum: 160))
    ]
    var btnBack = CustomBackButton()
    @StateObject var viewModel = crCustomViewModel()
    @State var name = ""
    @State var email = ""
    @State var phNumber = ""
    @State var searchTxt = ""
     var plstID : String
    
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
                    
                    Text("Courses")
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                        .frame(width: UIScreen.main.bounds.width-100, alignment: .center)
                        .offset(x:-10)
                    
                    Text("")
                }
                .frame(width: UIScreen.main.bounds.width, height:30, alignment: .leading)
                
            }//:End of top lines and back button
            
            CustomTextFIeldWithImage.init(titleText: "Search", descriptionText: $searchTxt, locationS: $locationS, didFinis: {
                viewModel.getPlaylistItem(parSearch: searchTxt, plstID: plstID)
            })
               
          
            
            ScrollView{
           
                if (viewModel.hasData)
                {
                            LazyVGrid.init(columns: layoutCategory,spacing: 10){
                                
                                ForEach(viewModel.currentUser.data?.customPlaylist?[0].courses ?? [CourseTT](),id:\.self){
                                    item in
                                    
                                    let currentVal:CourseTT = item
                                    
                                    let valItem:CourseObj = CourseObj.init(customPlaylistID: viewModel.currentUser.data?.customPlaylist?[0].id ?? 0, customPlaylistName: viewModel.currentUser.data?.customPlaylist?[0].name ?? "", courseID: currentVal.id ?? 0, courseName: currentVal.name ?? "", courseImage: currentVal.image ?? "", categoryID: 0, categoryName: "", categoryImage: "", interestTagID: 0, courseRating: currentVal.rating)
                                    
                                    CourseItem.init(courseItem: valItem)
                                   
                                        .onTapGesture {
                                            dataToTraverse.courseObjFromList = valItem
                                            viewModel.isActiveForCourseDetail = true
                                        }
                                    
                                    
                                  
                                }
                              
                            }
                            .padding(.leading,10)
                           
                   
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
            
            viewModel.getPlaylistItem(parSearch: searchTxt, plstID: plstID)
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

struct CourseCustomPlist_Previews: PreviewProvider {
    static var previews: some View {
        CourseCustomPlist( plstID: "")
    }
}

