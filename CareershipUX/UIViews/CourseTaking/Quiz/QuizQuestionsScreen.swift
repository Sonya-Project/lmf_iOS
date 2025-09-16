//
//  QuizQuestionsScreen.swift
//  CareershipUX
//
//  Created by Apple on 30/08/2022.
//

import Foundation
import SwiftUI

import SDWebImageSwiftUI

struct QuizQuestionsScreen: View {
    
    
    @StateObject var viewModel = quizQueViewModel()
    
    let layoutCategory = [
        GridItem(.fixed(50))
    ]
    @State var buttonSequence = false
    @State var isSelectionForOption = false
    @State var stringQueNo = ""
    @State var updateVal = true
    @State var stringEachPoint = ""
    @State var quesSelected = [String](repeating: "no", count: dataToTraverse.modelQuiz.count)
//    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @State var quizData = dataToTraverse.modelQuiz
    @State var indx = 0
    @State var currentSelectedMcq = -1
    var btnBack = CustomBackButton()
    @State var isCorrectAns="n"
@State var isTrueForHome = false
    @State var sendTOHome = false
    
    @Binding var isCOurseACTIVE : Bool
    
    init(isCOurseACTIVE: Binding<Bool>) {
        self._isCOurseACTIVE = isCOurseACTIVE
    }
    
    var body: some View {
        
        VStack {
            
            NavTitleWithoutBack.init(currentTitle: Binding.constant(quizData[indx].title ?? ""))
                
            
            
           
                VStack{
                    
                    HStack{
                        
                        
                        Text("")
                            .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                            .frame( alignment: .center)
                            .padding(.top,10)
                            .frame(width: UIScreen.main.bounds.width*0.3, alignment: .trailing)
                if updateVal {
                    Text("Question 0\(indx+1) / 0\(quizData.count )")
                .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                .frame( alignment: .center)
                .padding(.top,10)
                .offset(x:-5)
                .frame(width: UIScreen.main.bounds.width*0.3, alignment: .trailing)
                    }
                        Text("\(quizData[indx].perMcqsMarks ?? "0") Point")
                    .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                    .frame( alignment: .trailing)
                    .padding(.top,10)
                    .frame(width: UIScreen.main.bounds.width*0.3, alignment: .trailing)
                        
                    }
                    
                  
                    
                    
                    LongText.init(quizData[indx].question ?? "", 5)
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                        .multilineTextAlignment(.center)
                        .frame(width: UIScreen.main.bounds.width-20, alignment: .center)
                        .padding(.top,10)
                    
                    ScrollView{
                    
                  
                        
                        ForEach(0..<quizData[indx].quizMcqs!.count){
                            
                          val in
                            
                            if currentSelectedMcq == val
                            {
                            
                            SelectionView.init(currentTitle:Binding.constant(quizData[indx].quizMcqs?[val].choices ?? ""),isSelected: Binding.constant(true))
                                    .onTapGesture {
                                        
                                        let currentAns = quizData[indx].quizMcqs?[val].isCorrect
                                        
                                        if currentAns=="yes"
                                        {
                                         
                                           isCorrectAns = "yes"
                                        }
                                        else
                                        {
                                           
                                            isCorrectAns = "no"
                                        }
                                          
                                          currentSelectedMcq = val
                                        }
                            }
                            else
                            {
                                SelectionView.init(currentTitle:Binding.constant(quizData[indx].quizMcqs?[val].choices ?? ""),isSelected: Binding.constant(false))
                                        .onTapGesture {
                                            
                                            
                                            let currentAns = quizData[indx].quizMcqs?[val].isCorrect
                                            
                                            if currentAns=="yes"
                                            {
                                             
                                               isCorrectAns = "yes"
                                            }
                                            else
                                            {
                                                isCorrectAns = "no"
                                            }
                                            
                                            currentSelectedMcq = val
                                            }
                            }
              
                            
                            
                        }
                        
         //   LazyVGrid.init(columns: layoutCategory, spacing: 20){
                
             //   ForEach(quizData[indx].quizMcqs ?? [QuizMcq](),id:\.self){
                                
                 //       valI in
                    
              //  SelectionView.init(currentTitle:Binding.constant(valI.choices ?? ""),isSelected: $isSelectionForOption)
                             
               // .onTapGesture {
                 //       isSelectionForOption.toggle()
                 //   }
                //            }
                            
               //         }
                      
                    }
                    
                  
                    
                }
                
        
            Spacer()
            
            //MARK: - Start Button
            
            if buttonSequence
            {
               
                HStack{
                    
                
                    ZStack{
                     
                        Capsule()
                            .fill(Color("color_google"))
                           // .foregroundColor(ThemeColor.pink)
                            .padding(.vertical,10)
                            .padding(.trailing,10)
                        Text("Previous")
                            .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                            .foregroundColor(.black)
                    }
                    .frame(width: UIScreen.main.bounds.width*0.45, height: 70, alignment: .leading)
                    .onTapGesture {
                        isCOurseACTIVE = false
                        
//                        if indx == 0
//                        {
//
//                            isCorrectAns = "n"
//                        }else
//                        if indx == 1
//                        {
//                            isCorrectAns = "n"
//                            buttonSequence = false
//                            indx = indx - 1
//                        }else
//                        if indx == (quizData.count-1)
//                        {
//                            isCorrectAns = "n"
//                           buttonSequence = false
//                           indx = indx - 1
//                        }
//                        else
//                        if indx < quizData.count
//                        {
//                            isCorrectAns = "n"
//                            buttonSequence = false
//                        indx = indx - 1
//                        }
//                        else
//                        {
//
//                        }
                      
                    }
                   // .background(ThemeColor.pink)
                   
                    ZStack{
                        
                        Capsule()
                            .fill(ThemeColor.pink)
                           // .foregroundColor(ThemeColor.pink)
                            .padding(.vertical,10)
                            .padding(.trailing,10)
                        Text("Next")
                            .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                            .foregroundColor(.white)
                        
                    }
                    .frame(width: UIScreen.main.bounds.width*0.45, height: 70, alignment: .trailing)
                    .onTapGesture {
                        
                        quesSelected[indx]=isCorrectAns
                        if  quesSelected[indx]=="n"
                        {
                            return
                        }
                      
                        if indx == (quizData.count-1)
                        {
                         
                            dataToTraverse.modelResult.quiz_id=quizData[0].id ?? 0
                        dataToTraverse.modelResult.video_detail_id = dataToTraverse.videoDetail.id ?? 0
              
                            var currentMarks = 0.0
                            let totalMarks = Double(quizData[0].totalMarks ?? "0.0")!
                            let passingMarks = Double(quizData[0].passingMarks ?? "0.0")!
                            let perQueMArk = Double(quizData[0].perMcqsMarks ?? "0.0")!
                            
                            for val in quesSelected {
                                if val=="yes"
                                {
                                   currentMarks = currentMarks+1
                                }
                                else
                                {
                                    
                                }
                            }
                            
                            currentMarks = currentMarks*perQueMArk
                            
                            if currentMarks>=passingMarks
                            {
                                dataToTraverse.modelResult.result = "pass"
                            }
                            else
                            {
                                dataToTraverse.modelResult.result = "fail"
                            }
                            
                            dataToTraverse.modelResult.marks = currentMarks
                            dataToTraverse.modelResult.total_marks = totalMarks
                            
                        viewModel.postQuizResult(par: dataToTraverse.modelResult)
                           
                        }
                        else
                        if indx < quizData.count
                        {
                           
                        buttonSequence = true
                            currentSelectedMcq = -1
                        indx = indx + 1
                        }
                        else
                        {
                           
                            print("undefined")
                        }
                      
                    }
                   
                   // .background(ThemeColor.pink)
                }
                
                //.background(.black)
                .frame(width: UIScreen.main.bounds.width-20, height: 80, alignment: .bottom)
                .padding(.bottom,1)
                
            }
            else
            {
                ZStack{
                    
                    Capsule()
                        .fill(ThemeColor.pink)
                       // .foregroundColor(ThemeColor.pink)
                        .padding(.vertical,10)
                        .padding(.trailing,10)
                    
                    Text("Continue")
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                        .foregroundColor(.white)
                }
                .frame(width: UIScreen.main.bounds.width*0.95, height: 70, alignment: .trailing)
                .onTapGesture {
                    
                    quesSelected[indx]=isCorrectAns
                    if  quesSelected[indx]=="n"
                    {
                        return
                    }
                  
                    if indx == (quizData.count-1)
                    {
                     
                        dataToTraverse.modelResult.quiz_id=quizData[0].id
                    dataToTraverse.modelResult.video_detail_id = dataToTraverse.videoDetail.id ?? 0
          
                        var currentMarks = 0.0
                        let totalMarks = Double(quizData[0].totalMarks ?? "0.0")!
                        let passingMarks = Double(quizData[0].passingMarks ?? "0.0")!
                        let perQueMArk = Double(quizData[0].perMcqsMarks ?? "0.0")!
                        
                        for val in quesSelected {
                            if val=="yes"
                            {
                               currentMarks = currentMarks+1
                            }
                            else
                            {
                                
                            }
                        }
                        
                        currentMarks = currentMarks*perQueMArk
                        
                        if currentMarks>=passingMarks
                        {
                            dataToTraverse.modelResult.result = "pass"
                        }
                        else
                        {
                            dataToTraverse.modelResult.result = "fail"
                        }
                       
                        dataToTraverse.modelResult.marks = currentMarks
                        dataToTraverse.modelResult.total_marks = totalMarks
                        
                    viewModel.postQuizResult(par: dataToTraverse.modelResult)
                       
                       
                            
                            
                            
                        
                    }
                    else
                    if indx < quizData.count
                    {
                       
                    buttonSequence = true
                        currentSelectedMcq = -1
                    indx = indx + 1
                    }
                    else
                    {
                       
                        print("undefined")
                    }
                  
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
            if viewModel.hasData
            {
                if viewModel.currentValue.data?.result == "pass"
                {
                    VStack{
                        
                        Spacer()
                        
                        VStack{
                            
                            Text("Congratulations You Passed!")
                                .foregroundColor(.black)
                                .lineLimit(2)
                                .multilineTextAlignment(.leading)
                                .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.small))
                                .padding(.top,5)
                            
                            Text("Grade: \(viewModel.currentValue.data?.marks ?? "0.00") / \(viewModel.currentValue.data?.totalMarks ?? "0.00")")
                                .foregroundColor(.black)
                                .lineLimit(8)
                                .minimumScaleFactor(0.5)
                                .multilineTextAlignment(.center)
                                .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.small))
                                .frame(width: UIScreen.main.bounds.width-80)
                                .padding(.top,5)
                            
                            HStack{
                                
                                
                                ZStack{
                                 
                                    Capsule()
                                        .fill(ThemeColor.blue)
                                       // .foregroundColor(ThemeColor.pink)
                                        .padding(.vertical,10)
                                        .padding(.trailing,10)
                                    Text("Home")
                                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                                        .foregroundColor(.white)
                                }
                                .frame(width: UIScreen.main.bounds.width*0.35, height: 60, alignment: .leading)
                                .onTapGesture {
                                    
                                    
                                  //  NavigationUtil.popToRootView()
                                    isTrueForHome=true
                                    sendTOHome = false
                                }
                              
                              
                               // .background(ThemeColor.pink)
                               
                                ZStack{
                                    
                                    Capsule()
                                        .fill(ThemeColor.pink)
                                       // .foregroundColor(ThemeColor.pink)
                                        .padding(.vertical,10)
                                        .padding(.trailing,10)
                                    Text("Next")
                                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                                        .foregroundColor(.white)
                                    
                                }
                                .frame(width: UIScreen.main.bounds.width*0.35, height: 60, alignment: .trailing)
                                .onTapGesture {
                                    isTrueForHome=true
                                  //  isCOurseACTIVE = false
                                //    isTrueForMentee=true
                                }
                               
                               // .background(ThemeColor.pink)
                            }
                            NavigationLink("",destination: FeedbackScreen(lessonId: Binding.constant(""), isCOurseDetailActive: $isCOurseACTIVE, homeOrnot: $sendTOHome, txtmment:"", ratingV: 2),isActive: $isTrueForHome)
                                    .isDetailLink(false)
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
               else
                {
                    VStack{
                        
                        Spacer()
                        
                        VStack{
                            
                            Text("Unfortunately, you did not pass!")
                                .foregroundColor(.black)
                                .lineLimit(2)
                                .multilineTextAlignment(.leading)
                                .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.small))
                                .padding(.top,5)
                            
                            Text("Grade: \(viewModel.currentValue.data?.marks ?? "0.00") / \(viewModel.currentValue.data?.totalMarks ?? "0.00")")
                                .foregroundColor(.black)
                                .lineLimit(8)
                                .minimumScaleFactor(0.5)
                                .multilineTextAlignment(.center)
                                .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.small))
                                .frame(width: UIScreen.main.bounds.width-80)
                                .padding(.top,5)
                            
                            HStack{
                                
                                
//                                ZStack{
//
//                                    Capsule()
//                                        .fill(Color("color_blue"))
//                                       // .foregroundColor(ThemeColor.pink)
//                                        .padding(.vertical,10)
//                                        .padding(.trailing,10)
//                                    Text("Home")
//                                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
//                                        .foregroundColor(.white)
//                                }
//                                .frame(width: UIScreen.main.bounds.width*0.35, height: 60, alignment: .leading)
//                                .onTapGesture {
//                                  //  NavigationUtil.popToRootView()
//                                   // isTrueForMentor=true
//
//                                }
                              //  NavigationLink("",destination:MentoringFormAbout(),isActive: $isTrueForMentor)
                               // .background(ThemeColor.pink)
                               
                                ZStack{
                                    
                                    Capsule()
                                        .fill(ThemeColor.pink)
                                       // .foregroundColor(ThemeColor.pink)
                                        .padding(.vertical,10)
                                        .padding(.trailing,10)
                                    Text("Retry")
                                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                                        .foregroundColor(.white)
                                    
                                }
                                .frame(width: UIScreen.main.bounds.width*0.65, height: 60, alignment: .trailing)
                                .onTapGesture {
                                
                                  isCOurseACTIVE = false
                                  NavigationUtil.popToRootView()
                                //    isTrueForMentee=true
                                }
                                
                              //  NavigationLink("",destination:EmptyView(),isActive: $isTrueForMentee)
                               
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
    
    var currentSelections = NSDictionary()
    

}


//struct QuizQuestionsScreen_Previews: PreviewProvider {
//    static var previews: some View {
//        QuizQuestionsScreen( isCOurseACTIVE: Binding.constant(false))
//    }
//}




