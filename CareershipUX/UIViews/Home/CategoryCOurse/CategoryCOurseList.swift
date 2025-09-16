//
//  CategoryCOurseList.swift
//  CareershipUX
//
//  Created by Apple on 18/09/2022.
//

import SwiftUI

struct CategoryCOurseList: View {
    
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
                viewModel.getCatCourses(parSearch: searchTxt, plstID: dataToTraverse.currentCatId)
            })
               
          
            
            ScrollView{
           
                if (viewModel.hasData)
                {
                if (viewModel.currentUser.data?.categoryCourses?.count ?? 0 > 0)
                        {
LazyVGrid.init(columns: layoutCourse, spacing: 10){
                                
    ForEach(viewModel.currentUser.data?.categoryCourses?[0].courses ?? [Course](),id:\.self){
                    item in
                                    
            let valItem = item as Course
        
        let currentVal = CourseObj.init(customPlaylistID: 0, customPlaylistName: viewModel.currentUser.data?.categoryCourses?[0].name ?? "", courseID: (valItem.id ?? 0), courseName: valItem.name ?? "", courseImage:valItem.image ?? "", categoryID: 0, categoryName:  viewModel.currentUser.data?.categoryCourses?[0].name ?? "", categoryImage: "", interestTagID: 0, courseRating: valItem.rating ?? "0")
                                    
        CourseItem.init(courseItem: currentVal)
            .onTapGesture {
                    viewModel.isActiveForCourseDetail = true
                                dataToTraverse.courseObjFromList = currentVal
                                        }
                                    
                                }
                            }
                            
                            .padding(.leading,10)
                    }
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
            
            viewModel.getCatCourses(parSearch: "", plstID: dataToTraverse.currentCatId)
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

struct CategoryCOurseList_Previews: PreviewProvider {
    static var previews: some View {
        CategoryCOurseList()
    }
}
