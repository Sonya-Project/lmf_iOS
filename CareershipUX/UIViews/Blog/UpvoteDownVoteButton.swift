//
//  UpvoteDownVoteButton.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 10/10/2023.
//

import SwiftUI

struct UpvoteDownVoteButton: View {
    
    enum TintColor {
        case blue, red
    }
    
    enum SelectionType {
        case upvote,downvote
    }
    
    @State private var isSelected: Bool
    @State private var title: String
    private var tap: ((Bool)->Void)
    private var type: SelectionType
    private var color: TintColor = .blue
    private var votes: Int
    
    
    init(type: SelectionType,isVoted: Bool = false,tint: TintColor = .blue,vote: Int,onTap: @escaping ((Bool)->Void)) {
        self.isSelected = isVoted
        self.color = tint
        self.tap = onTap
        self.type = type
        self.votes = vote
        if isVoted {
            title = self.type == .upvote ? "Upvoted" :  "Downvoted"
        } else {
            title = self.type == .upvote ? "Upvote" :  "Downvote"
        }
    }
    var body: some View {
        Button {
            isSelected.toggle()
            if isSelected {
                title = self.type == .upvote ? "Upvoted" :  "Downvoted"
            } else {
                title = self.type == .upvote ? "Upvote" :  "Downvote"
            }
            tap(isSelected)
        } label: {
            HStack(spacing: 5) {
                Image(self.type == .upvote ? "upvote" : "downvote")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 13)
                    .foregroundStyle(isSelected ? .white : ( color == .red ? ThemeColor.pink : ThemeColor.blue))
                
                Text(title)
                    .font(.custom(CustomFontInter.Bold, size: 12))
                    .foregroundStyle(isSelected ? .white : ( color == .red ? ThemeColor.pink : ThemeColor.blue))
                
                if self.votes > 0 {
                    Rectangle().fill(isSelected ? .white : ( color == .red ? ThemeColor.pink : ThemeColor.blue)).frame(width: 1, height: 10)
                    
                    Text("\(self.votes)")
                        .font(.custom(CustomFontInter.Bold, size: 12))
                        .foregroundStyle(isSelected ? .white : ( color == .red ? ThemeColor.pink : ThemeColor.blue))
                }
                
            }
            .padding(.horizontal,10)
            .padding(.vertical,6)
            .background {
                if isSelected {
                    Capsule().fill(color == .red ? ThemeColor.pink : ThemeColor.blue)
                } else {
                    Capsule().stroke(color == .red ? ThemeColor.pink : ThemeColor.blue)
                }
            }
        }
    }
}

