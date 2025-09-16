//
//  BlogView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 10/10/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct BlogView: View {
    
    @Environment(\.dismiss) var dismiss
    @State private var comment: String = ""
    @GestureState var gestureOffset: CGFloat = 0.0
    @StateObject var viewModel = BlogViewModel()
    @EnvironmentObject var profile: TabBarViewModel
    private let id: Int
    
    init(_ id: Int) {
        self.id = id
    }
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            VStack {
                topNav
                if self.viewModel.blog != nil {
                    ScrollView {
                        titleText
                        blogImage
                        blogPost
                        upvoteDownvoteButtons
                        comments
                    }
                    sendCommentButton
                } else {
                    Spacer()
                }
            }
            commentListModal
            .navigationBarBackButtonHidden(true)
        }
        .overlay{
            if viewModel.isLoading {
                ShadowedProgressViews()
            }
        }
        .alert("Error", isPresented: $viewModel.isFailed) {
        } message: {
            Text(viewModel.errorMessage)
        }
        .onAppear {
            viewModel.loadBlogDetailScreen(id: self.id)
            loadHTMLContent()
        }
        .onTapGesture {
            UIApplication.shared.endEditing()
            UIScrollView.appearance().keyboardDismissMode = .interactive
        }
    }
    
    @State var attrStribgBlog:AttributedString = ""
    private func loadHTMLContent() {
          // Ensure this is only triggered once
          // guard !viewModel.isLoading else { return }
          
          // viewModel.isLoading = true
          if let attributedString = updateUIView(htmlString: htmlString) {
              attrStribgBlog = attributedString
          }
        viewModel.isLoading = false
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
            
            Spacer()
            
            Button {
                if (self.viewModel.blog.blogFavouriteUsers?.count ?? 0) == 0 {
                    self.viewModel.addBlogFavourite()
                } else {
//                    self.viewModel.deleteBlogFavourite()
                }
            } label: {
                Image((self.viewModel.blog != nil) ? ((self.viewModel.blog.blogFavouriteUsers?.count ?? 0) > 0 ? "Saved" : "UnSaved") : "UnSaved" )
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 31)
                    .foregroundColor(ThemeColor.blue)
            }
        }
        .padding(.horizontal,24)
    }
    
    var titleText: some View {
        Text(viewModel.blog.title ?? "")
            .frame(maxWidth: .infinity,alignment: .leading)
            .font(.custom(CustomFontInter.Bold, size: 24))
            .lineLimit(2)
            .padding(.top,12)
            .padding(.horizontal,24)
            
    }
    
    var blogImage: some View {
        WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(viewModel.blog.image ?? "")")).onSuccess { image, data, cache in
        }
        .resizable()
        .placeholder {
            RoundedRectangle(cornerRadius: 12)
                .fill(ThemeColor.lightBlue)
                .frame(height: 219)
        }
        .aspectRatio(contentMode: .fit)
        .cornerRadius(12, corners: .allCorners)
        .padding(.horizontal,24)
        
    }
    
    let htmlString = """
    <html>
    <head>
        <!-- Include Font Awesome for icons -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
        <style>
            /* Global styling */
            body {
                font-family: 'Arial', sans-serif;
                font-size: 14px;
                line-height: 1.6;
                background-color: #f4f4f4;
                color: #333;
                padding: 20px;
            }

            h1 {
                font-family: 'Georgia', serif;
                font-size: 32px;
                color: #4CAF50;
            }

            h2 {
                font-size: 28px;
                color: #333;
                margin-top: 20px;
            }

            p {
                font-size: 18px;
                margin-bottom: 20px;
            }

            .highlight {
                color: #FF6347; /* Tomato color */
            }

            /* Icon styling */
            .icon {
                font-size: 24px;
                margin-right: 10px;
            }

            /* Table styling */
            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
            }

            th, td {
                padding: 12px;
                text-align: left;
                border-bottom: 1px solid #ddd;
            }

            th {
                background-color: #f2f2f2;
                color: #333;
            }

            tr:nth-child(even) {
                background-color: #f9f9f9;
            }

            /* Link styling */
            a {
                text-decoration: none;
                color: #4CAF50;
            }

            a:hover {
                text-decoration: underline;
            }

            /* Footer styling */
            .footer {
                font-size: 12px;
                text-align: center;
                color: #777;
                margin-top: 40px;
            }
        </style>
    </head>
    <body>

        <h1>Welcome to My HTML Example with Icons, Links, and a Table</h1>
        <p>This is an example of a well-structured HTML document that includes a title, styled text, clickable links, Font Awesome icons, and a table. Below are some of the icons you can use:</p>

        <!-- Icons Section -->
        <p>
            <span class="icon"><i class="fas fa-home"></i></span> Home
            <span class="icon"><i class="fas fa-envelope"></i></span> Email
            <span class="icon"><i class="fas fa-phone"></i></span> Phone
            <span class="icon"><i class="fas fa-map-marker-alt"></i></span> Location
        </p>

        <!-- Clickable Link -->
        <p>Click here to visit <a href="https://www.google.com" class="highlight">Google</a></p>

        <h2>Sample Table</h2>
        <p>Below is a sample table showing some items:</p>

        <table>
            <thead>
                <tr>
                    <th>Item</th>
                    <th>Description</th>
                    <th>Price</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>Apple</td>
                    <td>A sweet red fruit</td>
                    <td>$1.00</td>
                </tr>
                <tr>
                    <td>Banana</td>
                    <td>A yellow fruit</td>
                    <td>$0.50</td>
                </tr>
                <tr>
                    <td>Orange</td>
                    <td>A citrus fruit</td>
                    <td>$0.75</td>
                </tr>
                <tr>
                    <td>Grapes</td>
                    <td>Small round fruits</td>
                    <td>$2.00</td>
                </tr>
            </tbody>
        </table>

    """
    
    var blogPost: some View {
//        ExpandableText("ChatGPT has thrusted AI into the cultural spotlight, drawing ChatGPT has thrusted AI into the cultural spotlight, drawing fresh developers’ interest in learning AI programming languages.\nNow corporations are scrambling to not be left behind in the AI race, opening doors for newer programmers with a solid grasp of the fundamentals as well as knowledge of how to work with generative AI.nowledge of how", lineLimit: 7)
//            .padding(.horizontal,24)
//        if let attributedText = updateUIView(htmlString: "htmlString") {
//                  Text(attributedText)
//                      .frame(maxWidth: .infinity, alignment: .leading)
//                      .font(.custom(CustomFontInter.Regular, size: 14)) // Correct font name format
//                      .padding(.horizontal, 24)
//              } else {
//                  Text("Failed to load content")
//                      .frame(maxWidth: .infinity, alignment: .leading)
//                      .font(.custom(CustomFontInter.Regular, size: 14))
//                      .padding(.horizontal, 24)
//              }
        
       // viewModel.blog.description ?? ""
        if let attributedText = updateUIView(htmlString: viewModel.blog.description ?? "") {
                  Text(attributedText)
                      .frame(maxWidth: .infinity, alignment: .leading)
                      .font(.custom(CustomFontInter.Regular, size: 14)) // Correct font name format
                      .padding(.horizontal, 24)
              } else {
                  Text(viewModel.blog.description ?? "")
                      .frame(maxWidth: .infinity, alignment: .leading)
                      .font(.custom(CustomFontInter.Regular, size: 14))
                      .padding(.horizontal, 24)
              }
    }
    
    func updateUIView(htmlString: String) -> AttributedString? {
           if let data = htmlString.data(using: .utf8) {
               if let nsAttributedString = try? NSAttributedString(
                   data: data,
                   options: [
                       .documentType: NSAttributedString.DocumentType.html,
                       .characterEncoding: String.Encoding.utf8.rawValue
                   ],
                   documentAttributes: nil
               ) {
                   // Convert NSAttributedString to AttributedString
                   return try? AttributedString(nsAttributedString)
               }
           }
           return nil
       }
    
    var upvoteDownvoteButtons: some View {
        HStack(spacing: 10) {
            upvoteButton
            downvoteButton
            Spacer()
        }
        .padding(.horizontal,24)
    }
    
    var upvoteButton: some View {
        Button {
            if viewModel.isVoted {
                viewModel.deleteBlogVoting(isDeleteUpVote: true)
            } else {
                viewModel.addBlogVoting(type: "upvoted")
            }
        } label: {
            HStack(spacing: 5) {
                Image("upvote")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 13)
                    .foregroundStyle(viewModel.isVoted ? .white : ThemeColor.blue)
                Text(viewModel.isVoted ? "Upvoted" : "Upvote")
                    .font(.custom(CustomFontInter.Bold, size: 12))
                    .foregroundStyle(viewModel.isVoted ? .white : ThemeColor.blue)
                
                if (self.viewModel.blog.upvoted ?? 0) > 0 {
                    Rectangle().fill(viewModel.isVoted ? .white : ThemeColor.blue).frame(width: 1, height: 10)
                    
                    Text("\(self.viewModel.blog.upvoted ?? 0)")
                        .font(.custom(CustomFontInter.Bold, size: 12))
                        .foregroundStyle(viewModel.isVoted ? .white : ThemeColor.blue)
                }
                
            }
            .padding(.horizontal,10)
            .padding(.vertical,6)
            .background {
                if viewModel.isVoted {
                    Capsule().fill(ThemeColor.blue)
                } else {
                    Capsule().stroke(ThemeColor.blue)
                }
            }
        }
    }
    
    var downvoteButton: some View {
        Button {
            if viewModel.isDownVoted {
                viewModel.deleteBlogVoting(isDeleteUpVote: false)
            } else {
                viewModel.addBlogVoting(type: "downvoted")
            }
        } label: {
            HStack(spacing: 5) {
                Image("downvote")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 13)
                    .foregroundStyle(viewModel.isDownVoted ? .white : ThemeColor.blue)
                Text(viewModel.isDownVoted ? "Downvoted" : "Downvote")
                    .font(.custom(CustomFontInter.Bold, size: 12))
                    .foregroundStyle(viewModel.isDownVoted ? .white : ThemeColor.blue)
                
                if (self.viewModel.blog.downvoted ?? 0) > 0 {
                    Rectangle().fill(viewModel.isDownVoted ? .white : ThemeColor.blue).frame(width: 1, height: 10)
                    
                    Text("\(self.viewModel.blog.downvoted ?? 0)")
                        .font(.custom(CustomFontInter.Bold, size: 12))
                        .foregroundStyle(viewModel.isDownVoted ? .white : ThemeColor.blue)
                }
                
            }
            .padding(.horizontal,10)
            .padding(.vertical,6)
            .background {
                if viewModel.isDownVoted {
                    Capsule().fill(ThemeColor.blue)
                } else {
                    Capsule().stroke(ThemeColor.blue)
                }
            }
        }
    }
    
    var comments: some View {
        VStack {
            HStack {
                Text("Comments")
                    .font(.custom(CustomFontInter.Bold, size: 20))
                if profile.profile?.isAdmin == 1 {
                    Button {
                        viewModel.deleteComments(ids: viewModel.comments.map({ $0.id ?? 0
                        }))
                    } label: {
                        HStack {
                            Text("( Delete All )")
                                .font(.custom(CustomFontInter.Medium, size: 15))
                            Image(systemName: "chevron.delete")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 10, height: 10)
                        }
                    }
                    .padding(.leading , 20)
                    .foregroundColor(.red)
                    
                }
                Spacer()
                if viewModel.comments.count != 0 {
                    Button {
                        viewModel.getCommentList()
                    } label: {
                        HStack {
                            Text("See All")
                                .font(.custom(CustomFontInter.Medium, size: 15))
                            Image(systemName: "chevron.forward")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 10, height: 10)
                        }
                    }
                    .foregroundColor(.gray)
                }
            }
            .padding(.horizontal,24)
            
            if viewModel.comments.count == 0 {
                Spacer()
                Text("No comments yet")
                    .font(.custom(CustomFontInter.Bold, size: 16))
                    .padding(.top,34)
                Spacer()
            } else {
                let count = viewModel.comments.count
                if count <= 4 {
                    ForEach(viewModel.comments) { comment in
                        CommentView(comment)
                    }
                } else {
                    ForEach(0...3,id:\.self) { index in
                        CommentView(viewModel.comments[index])
                    }
                }
                
            }
            
        }
    }
    
    var sendComment: some View {
        HStack(spacing: 10) {
            WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(profile.profile?.image ?? "")")).onSuccess { image, data, cache in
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
            
            
            HStack {
                TextField("Add a comment", text: $comment)
                    .font(.custom(CustomFontInter.Medium, size: 12))
                    .padding(.leading,20)
                
                Button {
                    if !comment.isEmpty || comment != "" {
                        UIApplication.shared.endEditing()
                        viewModel.sendComment(profile: self.profile.profile!,
                                              blogId: viewModel.blog.id ?? -1,
                                              comment: comment)
                        comment = ""
                    }
                } label: {
                    Text("Post")
                        .foregroundStyle(comment.count > 0 ? ThemeColor.pink :  ThemeColor.unSelectedGray)
                        .font(.custom(CustomFontInter.SemiBold, size: 12))
                }
                .disabled(comment.count == 0)
                .padding(.trailing,20)
            }
            .frame(height: 40)
            .background(.white)
            .clipShape(Capsule())
        }
        .padding(.vertical,20)
        .padding(.horizontal,24)
    }
    
    var sendCommentButton: some View {
        
        
        HStack(spacing: 10) {
            WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(profile.profile?.image ?? "")")).onSuccess { image, data, cache in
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
            
            Button {
                viewModel.getCommentList()
            } label: {
                HStack {
                    Text("Add a comment")
                        .foregroundStyle(.gray)
                        .font(.custom(CustomFontInter.Medium, size: 12))
                        .padding(.leading,20)
                    Spacer()
                }
            }
            .frame(height: 40)
            .background(.white)
            .clipShape(Capsule())
        }
        .padding(.vertical,20)
        .padding(.horizontal,24)
    }
    
    var commentListModal: some View {
        ZStack {
            if self.viewModel.offset != 0 {
                Color.gray
                    .opacity((-self.viewModel.offset / UIScreen.main.bounds.height) * 0.7)
                    .ignoresSafeArea(.all,edges: .top)
            }
            
            GeometryReader { proxy in
                let height = proxy.frame(in: .global).height
                ZStack {
                    ThemeColor.background
                        .cornerRadius(16, corners: [.topLeft,.topRight])
                    
                    VStack {
                        Capsule()
                            .fill(.gray)
                            .frame(width: 80,height: 5)
                            .padding(.top,11)
                        
                        Text("Comments")
                            .font(.custom(CustomFontInter.Bold, size: 20))
                        
                        
                        if viewModel.comments.count == 0 {
                            Spacer()
                            Text("No comments yet")
                                .font(.custom(CustomFontInter.Bold, size: 16))
                            Spacer()
                        } else {
                            ScrollView {
                                LazyVStack(spacing: 0) {
                                    ForEach(viewModel.comments,id: \.self) { comment in
                                        CommentView(comment)
                                            .onAppear{self.viewModel.loadMoreComment(comment: comment)}
                                    }
                                }
                            }
                        }
                        sendComment
                            .padding(.bottom,44)
                    }
                    .frame(maxHeight: .infinity,alignment: .top)
                }
                .offset(y: height + 44)
                .offset(y: -self.viewModel.offset > 0 ? -self.viewModel.offset <= (height) ?  self.viewModel.offset : -(height) : 0)
                .gesture(DragGesture().updating($gestureOffset, body: { value, out, _ in
                    out = value.translation.height
                    print(value.translation.height)
                    DispatchQueue.main.async {
                        self.self.viewModel.offset = gestureOffset + self.viewModel.lastOffset
                    }
                }).onEnded({ value in
                    let y = value.translation.height
                    withAnimation {
                        if y > 100 {
                            self.viewModel.offset = 0
                            self.viewModel.refreshCommentList()
                        } else if y < -100 {
                            self.viewModel.offset = -height
                        } else if y < 100 {
                            self.viewModel.offset = -height
                        }
                        self.viewModel.lastOffset = self.viewModel.offset
                        
                    }
                }))
                .onReceive(NotificationCenter.default.publisher(for: .dismissComments)) { _ in
                      dismiss()
                }
            }
        }
    }
    
}

#Preview {
    BlogView(1)
}

extension Notification.Name {
    static let dismissComments = Notification.Name("dismissCommentsAfterDel")
    static let refreshChatViewForDelMsg = Notification.Name("refreshChatViewForDelMsg")
}
