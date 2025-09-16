//
//  CommentViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 18/10/2023.
//

import Foundation
import Combine

class CommentViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var errorMessage: String = ""
    @Published var comment: Comment
    
    init(_ comment: Comment) {
        self.comment = comment
    }
    
    func addCommentVoting(id: Int) {
        let parameter: [String: Any] = ["blog_comment_id":id]
        var requestData: Data = Data()
        do {
            requestData = try JSONSerialization.data(withJSONObject: parameter, options: .prettyPrinted)
        } catch let error {
            print(error.localizedDescription)
            return
        }
        NetworkManager.shared.postDataWithAuth(endpoint: .addBlogCommentVoting, params: requestData, type: AddCommentVotingResponseModel.self).sink { completion in
            switch completion {
            case .finished:
                break
            case .failure(let error):
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                if let comment = model.data {
                    let blogCommentVoting = BlogCommentVoting(
                        id: comment.blogVoting?.id,
                        type: comment.blogVoting?.type,
                        blogCommentId: comment.blogVoting?.blogCommentId,
                        userId: comment.blogVoting?.userId,
                        votedCommentsUsers: CommentUserModel(id:Constant.sharedInstance.user?.id,
                                                             image: Constant.sharedInstance.user?.image,
                                                             fullName: Constant.sharedInstance.user?.full_name))
                    self.comment.upvoted! += 1
                    if (self.comment.blogCommentsVoting != nil) || (self.comment.blogCommentsVoting?.count ?? 0) > 0 {
                        self.comment.blogCommentsVoting?.append(blogCommentVoting)
                    } else {
                        self.comment.blogCommentsVoting = []
                        self.comment.blogCommentsVoting?.append(blogCommentVoting)
                    }
                }
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func deleteComments(ids: [Int]) {
        let parameter: [String: Any] = ["ids":"\(ids.map { String($0) }.joined(separator: ","))"]
        var requestData: Data = Data()
        do {
            requestData = try JSONSerialization.data(withJSONObject: parameter, options: .prettyPrinted)
        } catch let error {
            print(error.localizedDescription)
            return
        }
        
        NetworkManager.shared.postDataWithAuth(endpoint: .deleteAllComments, params: requestData, type: DeleteCommentResponseModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
              print("")
            case .failure(let error):
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
               
            } else {
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func deleteVoteOnComment(id: Int) {
        let parameter: [String: Any] = ["blog_comment_id":id]
        var requestData: Data = Data()
        do {
            requestData = try JSONSerialization.data(withJSONObject: parameter, options: .prettyPrinted)
        } catch let error {
            print(error.localizedDescription)
            return
        }
        NetworkManager.shared.postDataWithAuth(endpoint: .deleteBlogCommentVoting, params: requestData, type: DeleteCommentVotingResponseModel.self).sink { completion in
            switch completion {
            case .finished:
                break
            case .failure(let error):
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                if let comment = model.data {
                    self.comment.upvoted! -= 1
                    self.comment.blogCommentsVoting?.removeAll()
                }
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func isCurrentUserVoted() -> Bool {
        guard (comment.blogCommentsVoting?.count ?? 0) > 0 else {return false}
        return (comment.blogCommentsVoting?.contains(where: { voting in
            return (voting.votedCommentsUsers?.id ?? -1) == Constant.sharedInstance.userID
        })) ?? false
    }
}

struct AddCommentVotingResponseModel: Codable {
    var statusCode: Int?
    var data: BlogCommentVotingData?
    var status: String?
    var message: String?
    var error: String?
}

struct BlogCommentVotingData: Codable {
    var blogVoting: BlogCommentVoting?
    enum CodingKeys: String, CodingKey {
        case blogVoting = "blog_voting"
    }
}

struct DeleteCommentVotingResponseModel: Codable {
    var statusCode: Int?
    var data: DeleteBlogCommentVotingData?
    var status: String?
    var message: String?
    var error: String?
}

struct DeleteBlogCommentVotingData: Codable {
    var data: String?
}


