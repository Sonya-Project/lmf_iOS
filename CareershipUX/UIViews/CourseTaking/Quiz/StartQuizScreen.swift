//
//  StartQuizScreen.swift
//  CareershipUX
//
//  Created by Apple on 30/08/2022.
//

import SwiftUI

import SDWebImageSwiftUI

struct StartQuizScreen: View {
    
    // @Binding var lessonId : String?
    
//    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    var btnBack = CustomBackButton()
    
    @StateObject var viewModel = quizViewModel()
    
    @Binding var isCOurseDetailActive : Bool
    init(isCOurseDetailActive: Binding<Bool>) {
        self._isCOurseDetailActive = isCOurseDetailActive
    }
    
    var body: some View {
        
        VStack{
            if viewModel.currentValue.data?.quiz.count ?? 0 > 0 {
                NavBarTitleView.init(currentTitle: Binding.constant(viewModel.currentValue.data?.quiz[0].mainTitle ?? ""))
                
                VStack{
                
                if viewModel.hasData{
                    
                    Text(viewModel.currentValue.data?.quiz[0].title ?? "")
                    
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                    
                        .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                        .padding(.top,10)
                    
                    //MARK: - Start Button
                    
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
                    .onTapGesture {
                        dataToTraverse.modelQuiz = viewModel.currentValue.data?.quiz ?? [QuizElement.init(id: 0, title: "", mainTitle: "", passingMarks: "", perMcqsMarks: "", totalMarks: "", question: "", videoID: 0, videoDetailID: 0, courseID: 0, adminID: 0, createdAt: "", updatedAt: "", quizMcqs: nil)]
                        
                        viewModel.navToques = true
                        
                    }
                    .frame(width: UIScreen.main.bounds.width*0.95, height: 70, alignment: .trailing)
                    NavigationLink("",destination:QuizQuestionsScreen( isCOurseACTIVE: $isCOurseDetailActive),isActive: $viewModel.navToques)
                        .isDetailLink(false)
                    Divider()
                        .padding(.horizontal,20)
                    
                    
                    Text("Receive Grade")
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                        .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                        .padding(.top,10)
                    
                    Text("To Pass: \(viewModel.currentValue.data?.quiz[0].passingMarks ?? "0") / \(viewModel.currentValue.data?.quiz[0].totalMarks ?? "0")")
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                        .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                    
                    Text("Grade")
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                        .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                        .padding(.top,10)
                    
                    Text("-")
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                        .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                        .padding(.top,10)
                    
                }
                
            }
            
                Spacer()
            } else {
                if (!viewModel.showProgress) {
                    Text("Quiz Empty\nClick to go back")
                        .multilineTextAlignment(.center)
                        .onTapGesture {
                            NavigationUtil.popToRootView()
                        }
                }
            }
        }
        .onAppear(){
        
            viewModel.getCurrentVideoQuiz()
            if viewModel.currentValue.data?.quiz.count ?? 0 < 1 {
                isCOurseDetailActive = false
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


//struct StartQuizScreen_Previews: PreviewProvider {
//    static var previews: some View {
//        StartQuizScreen(isCOurseDetailActive: Binding.constant(true))
//    }
//}
