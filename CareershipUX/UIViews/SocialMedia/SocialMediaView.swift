//
//  SocialMediaView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 30/09/2023.
//

import SwiftUI

struct SocialMediaView: View {
    var image: String
    var id: String
    var body: some View {
        
        Button {
            if let url = URL(string: id) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            }
        } label: {
            
            HStack(spacing: 8) {
                Image(image)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 24, height: 24)
                    .foregroundStyle(ThemeColor.blue)
                
                Text(id)
                    .font(.custom(CustomFontInter.Medium, size: 15))
                    .foregroundStyle(.black)
                    .frame(maxWidth: .infinity,alignment: .leading)
                    .lineLimit(1)
                
            }
            .padding(.horizontal,16)
            .padding(.vertical,18)
            .background(
                Capsule()
                    .fill(.white.opacity(0.6))
                    .background(Capsule()                                        .stroke(Color(uiColor: UIColor(red: 31/255, green: 120/255, blue: 1, alpha: 0.26))))
            )
        }
    }
}

#Preview {
    SocialMediaView(image: "mdi_instagram", id: "natalie.winston")
}

struct SocialMediaEditView: View {
    @State var image: String
    @Binding var id: String
    var placeholder: String
    var body: some View {
        HStack(spacing: 8) {
            Image(image)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24, height: 24)
                .foregroundStyle(ThemeColor.blue)
            TextField(placeholder, text: $id)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
                .font(.custom(CustomFontInter.Medium, size: 15))
                .frame(maxWidth: .infinity,alignment: .leading)
            
        }
        .padding(.horizontal,16)
        .padding(.vertical,18)
        .background(
            Capsule()
                .fill(.white.opacity(0.6))
                .background(Capsule()                                        .stroke(Color(uiColor: UIColor(red: 31/255, green: 120/255, blue: 1, alpha: 0.26))))
        )
    }
}
