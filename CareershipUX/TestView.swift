//
//  TestView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 16/09/2023.
//

import SwiftUI


struct TestView: View {
    
    //@ObservedObject var viewModel = LocationDataManager()
    
    var body: some View {
        VStack {
            Button {
                //viewModel.startLocation()
            } label: {
                Text("Start location")
            }
            
        }
    }
}
struct TestView_Previews: PreviewProvider {
    static var previews: some View {
        TestView()
    }
}
