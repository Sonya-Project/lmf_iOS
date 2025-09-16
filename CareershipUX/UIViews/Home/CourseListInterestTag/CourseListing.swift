//
//  CourseListing.swift
//  CareershipUX
//
//  Created by Apple on 17/09/2022.
//

import SwiftUI

struct CourseListing: View {
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    let layoutCategory = [
        GridItem(.flexible()
                
                ),
        GridItem(.flexible()
                
                )
    ]
    let layoutCourse = [
        GridItem(.adaptive(minimum: 160 ,maximum: 160))
    ]
    var btnBack = CustomBackButton()
    @StateObject var viewModel = crListViewModel()
    @State var name = ""
    @State var email = ""
    @State var phNumber = ""
    @State var searchTxt = ""
    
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
                viewModel.getCategoryList(parSearch: searchTxt)
            })
               
          
            
            ScrollView{
           
                if (viewModel.hasData)
                {
                            LazyVGrid.init(columns: layoutCourse, spacing: 10){
                                
                                ForEach(viewModel.currentUser.data?.interestBaseCourseList ?? [CourseObj](),id:\.self){
                                    item in
                                    
                                    let valItem = item as CourseObj
                                    
                                    CourseItem.init(courseItem: valItem)
                                        .onTapGesture {
                                            viewModel.isActiveForCourseDetail = true
                                            dataToTraverse.courseObjFromList = valItem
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
                    NavigationLink("",destination:CourseDetailScreen(),isActive: $viewModel.isActiveForCourseDetail)
                    
                   
                }
                
            }
            Spacer()
    
        }
        .onAppear(){
            
            viewModel.getCategoryList(parSearch: "")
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
        .alert(isPresented: $viewModel.showAlert)
        {
            Alert(title: Text(viewModel.alertTxt))
        }
        
    }
}

struct CourseListing_Previews: PreviewProvider {
    static var previews: some View {
        CourseListing()
    }
}


