//
//  ConnectHome.swift
//  CareershipUX
//
//  Created by Apple on 04/09/2022.
//

import SwiftUI

struct ConnectHome: View {
    
    let layoutCategory = [
        GridItem(.flexible()
                
                ),
        GridItem(.flexible()
                
                )
        
    ]
   
    @StateObject var viewModel = connectViewModel()
    @State var currentState="first"
    @State var isTrueForMentorP = false
    @State var isTrueForMenteeP = false
    @State var isTrueForMentor = false
    @State var isTrueForMentee = false
    var arrS = [1,2,3,4,5,67,88,9,0,0,8,65,4,3,34]
  
    init(){
        // UITabBar.appearance().isHidden = true
    }
    
    
    var body: some View {
        NavigationView{
        VStack{
           
            NavTitleWithoutBack.init(currentTitle: Binding.constant("Connect"))
            CustomTextFIeldWithImage.init(titleText: "Search", descriptionText: Binding.constant(""), locationS: Binding.constant(""), didFinis: {
                
            })
            ScrollView{
            VStack{
                
                if viewModel.haveSuggestedMentors{
                LazyVGrid.init(columns: layoutCategory, spacing: 5){
                    ForEach(viewModel.currentValue.data?.data ?? [Datum.init(id: 0, fullName: "", email: "", ethnicity: "", identify: "", currentlyDo: "", country: "", linkedURL: "", industry: "", support: "", currentlyWork: "", programme: "", university: "", instructor: "", lastDate: "", duration: "", bio: "", mentoringGuide: "", termsCondition: "", image: "", status: "", userID: 0, createdAt: "", updatedAt: "", videos: nil)],id:\.self){
                        
                        item in
                        
                        let currentItem:Datum = item
                        if viewModel.justSHowMenteeMentor
                        {
                            if viewModel.menteeID==currentItem.id ?? 0{
                        MentorTab(titleText: "df", categoryObject: Category.init(id: 0, name: "", image: "", status: "", adminID: 0, createdAt: "", updatedAt: ""), currentValue: currentItem)
                            .onTapGesture {
                                
                                isTrueForMentorP = true
                                dataToTraverse.datumVal = currentItem
                                
                            }
                        }}
                        else
                        {
                            MentorTab(titleText: "df", categoryObject: Category.init(id: 0, name: "", image: "", status: "", adminID: 0, createdAt: "", updatedAt: ""), currentValue: currentItem)
                                .onTapGesture {
                                    
                                    isTrueForMentorP = true
                                    dataToTraverse.datumVal = currentItem
                                    
                                }
                        }
                        
                    }
                }
                .frame(width: UIScreen.main.bounds.width, alignment: .leading)
            }
                if viewModel.haveMenteeRequests{
                    
                LazyVGrid.init(columns: layoutCategory, spacing: 5){
                    ForEach(viewModel.currentValue2.data?.data ?? [MenteeRequest](),id:\.self){
                        
                        item in
                        
                        let currentItem:MenteeRequest = item
                        if viewModel.justSHowMenteeMentor
                        {
                            if viewModel.menteeID==currentItem.menteeRequestForm?.id ?? 0{
                        MenteeTab(titleText: "df", categoryObject: Category.init(id: 0, name: "", image: "", status: "", adminID: 0, createdAt: "", updatedAt: ""), currentValue: currentItem)
                            .onTapGesture {
                                dataToTraverse.menteeRe = currentItem
                                isTrueForMenteeP = true
                                
                            }}
                        }
                            else
                            {
                                MenteeTab(titleText: "df", categoryObject: Category.init(id: 0, name: "", image: "", status: "", adminID: 0, createdAt: "", updatedAt: ""), currentValue: currentItem)
                                    .onTapGesture {
                                        dataToTraverse.menteeRe = currentItem
                                        isTrueForMenteeP = true
                                        
                                    }
                            }
                        
                    }
                }
                .frame(width: UIScreen.main.bounds.width, alignment: .leading)
            }
            
            }
                NavigationLink("",destination:MentorProfile(currentValue: dataToTraverse.datumVal,justSHowBottom: $viewModel.justSHowMenteeMentor, currentBackStatus: $isTrueForMentorP),isActive: $isTrueForMentorP)
                .isDetailLink(false)
                NavigationLink("",destination:MenteeProfile(currentValue: dataToTraverse.menteeRe,currentBackStatus: $isTrueForMenteeP, justSHowBottom: $viewModel.justSHowMenteeMentor),isActive: $isTrueForMenteeP)
                    .isDetailLink(false)
            .padding(.top,5)
            }
            Spacer()
          
        }
        .onAppear(){
            viewModel.showForm = false
            viewModel.getStatusOfUser(val: "")
           
            
            if viewModel.hasData{
                
                
            }
           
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
            if (viewModel.showProgress)
            {
                ShadowedProgressViews()
            }
          
            if viewModel.showForm{
            if  dataToTraverse.currentRole == "none"
            {
               
                VStack{
                    
                    Spacer()
                    
                    VStack{
                        
                        Text("Do you want to be a Mentor/Mentee?")
                            .foregroundColor(.black)
                            .lineLimit(2)
                            .multilineTextAlignment(.leading)
                            .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.small))
                            .padding(.top,5)
                        
                        Text("Due to the amazing success we've had with ourmentoring programme, we will be launching another programme this autumn. The programme itself will be for 3 months; please use this form to share your interest and sign up. ")
                            .foregroundColor(.black)
                            .lineLimit(8)
                            .minimumScaleFactor(0.5)
                            .multilineTextAlignment(.center)
                            .font(.custom(CustomFontInter.Light, size: CustomFontSize.xx_small))
                            .frame(width: UIScreen.main.bounds.width-80)
                            .padding(.top,5)
                        Spacer()
                        HStack{
                            
                            
                            ZStack{
                             
                                Capsule()
                                    .fill(Color("color_blue"))
                                   // .foregroundColor(ThemeColor.pink)
                                    .padding(.vertical,10)
                                    .padding(.trailing,10)
                                Text("Mentor")
                                    .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                                    .foregroundColor(.white)
                            }
                            .frame(width: UIScreen.main.bounds.width*0.35, height: 60, alignment: .leading)
                            .onTapGesture {
                                
                                isTrueForMentor=true
                                dataToTraverse.currentMentoringForm.role = "mentor"
                            }
                            NavigationLink("",destination:MentoringFormAbout(goToNext: $isTrueForMentor),isActive: $isTrueForMentor)
                                .isDetailLink(false)
                           // .background(ThemeColor.pink)
                           
                            ZStack{
                                
                                Capsule()
                                    .fill(ThemeColor.pink)
                                   // .foregroundColor(ThemeColor.pink)
                                    .padding(.vertical,10)
                                    .padding(.trailing,10)
                                Text("Mentee")
                                    .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                                    .foregroundColor(.white)
                                
                            }
                            .frame(width: UIScreen.main.bounds.width*0.35, height: 60, alignment: .trailing)
                            
                            .onTapGesture {
                                dataToTraverse.currentMentoringForm.role = "mentee"
                                isTrueForMentee=true
                            }
                            
                            NavigationLink("",destination:MentoringFormAbout(goToNext: $isTrueForMentee),isActive: $isTrueForMentee)
                                .isDetailLink(false)
                            
                           // .background(ThemeColor.pink)
                        }
                        
                        //.background(.black)
                      
                      
                        
                        
                      
                    }
                    .frame(width: UIScreen.main.bounds.width-50, height: UIScreen.main.bounds.width-200, alignment: .center)
                    .background(.white)
                    .cornerRadius(18)
                    .shadow(radius: 5)
                    Spacer()
                    
                }
            .frame(width: UIScreen.main.bounds.width, height:  UIScreen.main.bounds.height, alignment: .center)
            .background(Color("BackgroundMain-blurr"))
            
                
            }
        }
            
        }
        .alert(isPresented: $viewModel.showAlert)
        {
            Alert(title: Text(viewModel.alertTxt))
        }
    }
        
    }
  
}

struct ConnectHome_Previews: PreviewProvider {
    static var previews: some View {
        ConnectHome()
    }
}
