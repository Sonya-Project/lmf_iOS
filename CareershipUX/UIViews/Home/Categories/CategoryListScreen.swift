//
//  CategoryListScreen.swift
//  CareershipUX
//
//  Created by Apple on 14/09/2022.
//

import SwiftUI

struct CategoryListScreen: View {
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    let layoutCategory = [
        GridItem(.adaptive(minimum: 80))
    ]
    var btnBack = CustomBackButton()
    @StateObject var viewModel = catViewModel()
    @State var name = ""
    @State var email = ""
    @State var phNumber = ""
    @State var searchTxt = ""
    @State var moveTOCOURSES = false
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
                    
                    Text("Course Categories")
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
                    VStack{
                        
                 
                        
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
                        
                    }
                    .padding(.top)
                    NavigationLink("",destination: CategoryCOurseList(),isActive: $moveTOCOURSES)
                        .isDetailLink(false)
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

struct CategoryListScreen_Previews: PreviewProvider {
    static var previews: some View {
        CategoryListScreen()
    }
}
