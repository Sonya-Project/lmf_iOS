import SwiftUI

struct RequestView: View {
    var body: some View {
        VStack {
            Spacer().frame(height: 100)
            ZStack(alignment: .top) {
                VStack(spacing: -20) {
                    Spacer().frame(height: 130)
                    HStack {
                        Button(action: {
                            
                        }, label: {
                            Capsule()
                                .fill(ThemeColor.blue)
                                .overlay(
                                    Text("View Profile")
                                        .tint(.white)
                                )
                                .frame(height: 40)
                        })
                        Button(action: {
                            
                        }, label: {
                            Capsule()
                                .fill(ThemeColor.blue)
                                .overlay(
                                    Text("Chat")
                                        .tint(.white)
                                )
                                .frame(height: 40)
                        })
                    }.padding(.horizontal)
                    VStack(alignment: .leading, spacing: 30) {
                        Spacer().frame(height: 2)
                        VStack(alignment: .leading) {
                            Text("Message")
                                .bold()
                            Spacer().frame(height: 10)
                            Text("Hi I want to connect with you ")
                        }
                        VStack(alignment: .leading) {
                            Text("Program Details")
                                .bold()
                            Spacer().frame(height: 10)
                            HStack(spacing: 30) {
                                VStack {
                                    Text("Started On")
                                        .bold()
                                    Spacer().frame(height: 10)
                                    Text("--")
                                }
                                Spacer().frame(width: 60)
                                VStack {
                                    Text("Ended On")
                                        .bold()
                                    Spacer().frame(height: 10)
                                    Text("--")
                                }
                            }
                        }
                    }
                    .padding(.leading, 10)
                    .frame(minWidth: 0,
                           maxWidth: .infinity,
                           //        minHeight: 0,
                           //        maxHeight: .infinity,
                           alignment: .topLeading
                    )
                    .background(Color(hex: "#1F78FF").opacity(0.1))
                }
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(.blue, lineWidth: 1)
                )
                .padding(.horizontal, 10)
                Circle()
                    .fill(.gray)
                    .frame(width: 100, height: 100)
                    .padding(.top, 20)
                    .offset(x: 0, y: -70)
            }
            Button(action: {
                
            }, label: {
                Capsule()
                    .fill(ThemeColor.pink)
                    .overlay(
                        Text("Cancel Membership")
                            .bold()
                            .tint(.white)
                    )
                    .frame(height: 50)
                    .padding(.horizontal, 30)
            })
            Spacer()
        }
    }
}

#Preview {
    RequestView()
}
