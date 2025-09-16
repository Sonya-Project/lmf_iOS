//
//  CommentView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 10/10/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct CommentView: View {
    
    @ObservedObject var viewModel: CommentViewModel
    
     var isUserAdmin: Int {
        get {
            UserDefaults.standard.value(forKey: "ifUserAdmin") as? Int ?? 0
        }
    }
    
    init(_ comment: Comment) {
        viewModel = CommentViewModel(comment)
    }
    
    var body: some View {
        VStack {
            HStack(alignment: .top, spacing: 10) {
                WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(viewModel.comment.commentedUsers?.image ?? "")")).onSuccess { image, data, cache in
                }
                .resizable()
                .placeholder {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.white)
                        .frame(width: 40,height: 40)
                    
                }
                .scaledToFill()
                .frame(width: 40,height: 40)
                .cornerRadius(12, corners: .allCorners)
                
                VStack(alignment: .leading) {
                    titleView
                    
                    Text(viewModel.comment.comment ?? "")
                        .font(.custom(CustomFontInter.Regular, size: 12))
                    
                    UpvoteDownVoteButton(type: .upvote,
                                         isVoted: viewModel.isCurrentUserVoted()
                                         ,tint: .red,
                                         vote: viewModel.comment.upvoted ?? -1) { selected in
                        if selected {
                            viewModel.addCommentVoting(id: viewModel.comment.id ?? -1)
                        } else {
                            viewModel.deleteVoteOnComment(id: viewModel.comment.id ?? -1)
                        }
                    }
                }
            }
            .frame(minHeight: 84)
            .padding(.horizontal,24)
            Divider()
        }
    }
    
    var titleView: some View {
        HStack {
            Text(viewModel.comment.commentedUsers?.fullName ?? "")
                .font(.custom(CustomFontInter.SemiBold, size: 16))
            
            Spacer()
            if isUserAdmin == 1 {
                Button {
                    viewModel.deleteComments(ids: [viewModel.comment.id ?? 0])
                    DispatchQueue.main.async {
                        NotificationCenter.default.post(name: .dismissComments, object: nil)
                    }
                } label: {
                    HStack(spacing: 18) {
                        Image("Bin")
                            .resizable()
                            .frame(width: 20,height: 20)
                            .foregroundStyle(ThemeColor.pink)
                    }
                    .padding(.vertical,10)
                }
                .padding(.horizontal,10)
            }
            Text(viewModel.comment.createdAt?.formatSenderMessageTime(fromFormat: "yyyy-dd-dd'T'HH:mm:ss.SSS'Z'") ?? "")
                .font(.custom(CustomFontInter.Medium, size: 12))
                .foregroundColor(.gray)
            
        }
    }
}


#Preview {
    CommentView(Comment())
}
