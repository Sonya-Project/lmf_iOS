//
//  IntrstTagSetting.swift
//  CareershipUX
//
//  Created by Apple on 18/09/2022.
//

import SwiftUI

struct IntrstTagSetting: View {
    
    @State private var userOTP = ""
    
    @StateObject var viewModel = interestViewModel()

    let layoutCategory = [
        GridItem(.adaptive(minimum: 100))
    ]

    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    var btnBack = CustomBackButton()
       
    
    
    
    
    var body: some View {
        
    VStack{
            //MARK: Background and top nav back icon
            
        
    ZStack{
        Image("upper_lines")
            .scaledToFill()
            .frame(width: UIScreen.main.bounds.width, height:30, alignment: .top)
            .ignoresSafeArea()
        HStack{
            
            CustomBackButton()
                .frame( alignment: .leading)
                .padding(.leading,10)
            
            Text("")
                .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                .frame(width: UIScreen.main.bounds.width-100, alignment: .center)
                .offset(x:-10)
            
            Text("")
        }
        .frame(width: UIScreen.main.bounds.width, height:30, alignment: .leading)
        
    }//:End of top lines and back button
    
    
               //MARK: Title Texts
            Text("Personalise your Experience")
                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.xl_large))
                .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
                
               
            Text("Choose your interests.")
                .foregroundColor(.black)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
                .padding(.bottom)
           
               //MARK: Email Textfield
             
               if viewModel.hasData{
               ScrollView(.vertical){
               LazyVGrid.init(columns: layoutCategory, spacing: 20){
                   ForEach($viewModel.currentValue,id:\.self){
                       item in
                       
                IterestScreenItem.init(currentObject:item)

                   }
                }
            }
        }
  
            
            Spacer()
    
            //MARK: Reset button
            
           Group{
               
               CustomButtonPink(buttonText: "Next")
                   .padding()
               .onTapGesture {
                   
                   if !(viewModel.currentValue.isEmpty)
                   {
                       var stringData = [String]()
                       
                       for itemVal in viewModel.currentValue {
                           if itemVal.isSelected==true
                           {
                               let strgnV = itemVal.id?.description ?? "-"
                               
                               stringData.append(strgnV)
                           }
                       }
                   
                   viewModel.showProgress = true
                   viewModel.postInterestTag(par: stringData)
                   }
               }
               
               NavigationLink("",destination:BottomBar(),isActive: $viewModel.isActiveForVerification)
               
                .alert(isPresented: $viewModel.showAlert) {
                           Alert(title: Text(viewModel.alertTxt))
                    }
                }
        
       
          //:End of content screen ScrollView
           
            
            
          
        }
    .onAppear()
        {
            viewModel.getInterestData(par: ["" :""])
        }
       
        .overlay {
            if (viewModel.showProgress)
            {
                ShadowedProgressViews()
            }
            
        }
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
      // .ignoresSafeArea()
        .background(ThemeColor.background)
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
        .navigationBarItems(leading: btnBack)
    }
}

struct IntrstTagSetting_Previews: PreviewProvider {
    static var previews: some View {
        IntrstTagSetting()
    }
}
