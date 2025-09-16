//
//  EventCardListView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 08/10/2023.
//

import SwiftUI

struct EventCardListView: View {
    
    @Environment(\.dismiss) var dismiss
    var eventItems: [UpcomingEvent]
    
    init(eventItems: [UpcomingEvent]) {
        self.eventItems = eventItems
    }
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            VStack(spacing: 0) {
                topNav
                ScrollView {
                    VStack(spacing: 15) {
                        ForEach(0..<eventItems.count, id: \.self) { index in
                            NavigationLink {
                                EventDetailScreen(eventItem: eventItems[index])
                            }
                            label: {
                                EventCardView(image: eventItems[index].image ?? "",
                                              name: eventItems[index].name ?? "",
                                              description: eventItems[index].upcomingEventDescription ?? "",
                                              startDate: eventItems[index].startDate ?? "",
                                              time: eventItems[index].createdAt ?? "")
                            }
                        }
                    }
                    .padding(.horizontal,24)
                    .padding(.vertical,24)
                }
            }
            
            .navigationBarHidden(true)
            .navigationBarBackButtonHidden(true)
        }
    }
    
    var topNav: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image("BackArrow")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 21)
            }
            
            Text("Events")
                .font(.custom(CustomFontInter.Bold, size: 22))
            Spacer()
        }
        .padding(.horizontal,24)
    }
}

//#Preview {
//    EventCardListView()
//}
