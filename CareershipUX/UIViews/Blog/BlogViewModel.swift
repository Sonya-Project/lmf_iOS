//
//  BlogViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 17/10/2023.
//

import Foundation
import Combine
import UIKit
import SwiftUI

class BlogViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var errorMessage: String = ""
    @Published var comments: [Comment] = []
    @Published var blog: Blog!
    @Published var isVoted: Bool = false
    @Published var isDownVoted: Bool = false
    @Published var pagination: Pagination!
    @Published var offset: CGFloat = 0.0
    @Published var lastOffset: CGFloat = 0.0
  var idFromView = 0
    
    private var dispatchGroup: DispatchGroup?
    
    func loadMoreComment(comment: Comment) {
        if (comment.id ?? -1) == (comments.last?.id ?? -1) && (self.pagination.page ?? 1) != (self.pagination.pages ?? 1){
            guard self.blog != nil else{return}
            getMoreComments(blogId: self.blog.id ?? -1,page: (self.pagination.page ?? 0) + 1)
        }
    }
    
    func loadBlogDetailScreen(id: Int) {
        self.isLoading = true
        idFromView = id
        dispatchGroup = DispatchGroup()
        
        dispatchGroup?.enter()
        getBlog(id: id)
        
        dispatchGroup?.enter()
        getComments(blogId: id)
        
        dispatchGroup?.notify(queue: .main) {
            self.isLoading = false
            if self.errorMessage != "" {
                self.isFailed = true
            }
        }
    }
    
    
    func loadBlogDetailScreenBg(id: Int) {
        idFromView = id
        dispatchGroup = DispatchGroup()
        
        dispatchGroup?.enter()
        getBlog(id: id)
        
        dispatchGroup?.enter()
        getComments(blogId: id)
        
        dispatchGroup?.notify(queue: .main) {
            self.isLoading = false
            if self.errorMessage != "" {
                self.isFailed = true
            }
        }
    }
    
    private func getBlog(id: Int) {
        NetworkManager.shared.getDataWithQuery(endpoint: .viewAllBlogs, parameters: ["id":"\(id)"], type: BlogListingModelResponse.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.dispatchGroup?.leave()
            case .failure(let error):
                self.dispatchGroup?.leave()
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                self.blog = model.data?.blogs?.first
                self.pagination = model.data?.pagination
                
                self.isVoted = false
                self.isDownVoted = false
                
                guard let blog = self.blog else { return }
                guard let BlogVOte = blog.blogVoting else {return}
                guard BlogVOte.count > 0 else { return }
                guard let voting = self.blog.blogVoting?.first else {return}
                
                if (voting.type ?? "") == "upvoted" {
                    self.isVoted = true
                    self.isDownVoted = false
                } else {
                    self.isVoted = false
                    self.isDownVoted = true
                }
                
            } else {
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    private func getComments(blogId: Int) {
        isLoading = true
        NetworkManager.shared.getDataWithAuthnAppendID(endpoint: .viewBlogComments, params: "/\(blogId)?per_page=4&page=1", type: CommentResponseModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.dispatchGroup?.leave()
            case .failure(let error):
                self.dispatchGroup?.leave()
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                self.pagination = model.data?.pagination
                self.comments = model.data?.blogsComment ?? []
            } else {
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func refreshCommentList() {
        NetworkManager.shared.getDataWithAuthnAppendID(endpoint: .viewBlogComments, params: "/\(self.blog.id ?? -1)?per_page=4&page=1", type: CommentResponseModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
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
                self.pagination = model.data?.pagination
                self.comments = model.data?.blogsComment ?? []
            } else {
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func getCommentList() {
        NetworkManager.shared.getDataWithAuthnAppendID(endpoint: .viewBlogComments, params: "/\(self.blog.id ?? -1)?per_page=10&page=1", type: CommentResponseModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                withAnimation {
                    self.offset = -(UIScreen.main.bounds.height)
                    self.lastOffset = self.offset
                }
            case .failure(let error):
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                self.pagination = model.data?.pagination
                self.comments = model.data?.blogsComment ?? []
            } else {
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func getCommentListBg() {
        NetworkManager.shared.getDataWithAuthnAppendID(endpoint: .viewBlogComments, params: "/\(self.blog.id ?? -1)?per_page=10&page=1", type: CommentResponseModel.self)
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
                self.pagination = model.data?.pagination
                self.comments = model.data?.blogsComment ?? []
            } else {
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
                withAnimation {
                    self.offset = -(UIScreen.main.bounds.height)
                    self.lastOffset = self.offset
                }
            case .failure(let error):
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                self.getCommentListBg()
            } else {
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    private func getMoreComments(blogId: Int,page: Int) {
        NetworkManager.shared.getDataWithAuthnAppendID(endpoint: .viewBlogComments, params: "/\(blogId)?per_page=10&page=\(page)", type: CommentResponseModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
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
                self.pagination = model.data?.pagination
                self.comments.append(contentsOf: model.data?.blogsComment ?? [])
            } else {
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func sendComment(profile: UserProfileResponse,blogId: Int,comment: String) {
        let parameter: [String: Any] = ["blog_id":blogId,
                                        "comment":comment]
        var requestData: Data = Data()
        do {
            requestData = try JSONSerialization.data(withJSONObject: parameter, options: .prettyPrinted)
        } catch let error {
            print(error.localizedDescription)
            return
        }
        NetworkManager.shared.postDataWithAuth(endpoint: .addBlogComments, params: requestData, type: CommentPostResponseModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.isLoading = false
            case .failure(let error):
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                if let comment = model.data {
                    let newComment = Comment(id: comment.id, 
                                             upvoted: comment.upvoted,
                                             blogId: comment.blogId,
                                             comment: comment.comment,
                                             userId: comment.userId,
                                             createdAt: comment.createdAt,
                                             commentedUsers: CommentUserModel(id: profile.id,image: profile.image,fullName: profile.fullName))
                    self.comments.insert(newComment, at: 0)
                }
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func addBlogVoting(type: String) {
        let parameter: [String: Any] = ["blog_id":self.blog.id ?? -1,
                                        "type":type]
        var requestData: Data = Data()
        do {
            requestData = try JSONSerialization.data(withJSONObject: parameter, options: .prettyPrinted)
        } catch let error {
            print(error.localizedDescription)
            return
        }
        NetworkManager.shared.postDataWithAuth(endpoint: .addBlogVoting, params: requestData, type: CommentPostResponseModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.isLoading = false
            case .failure(let error):
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                if type == "upvoted" {
                    self.blog.upvoted = (self.blog.upvoted ?? 0) + 1
                    if (self.blog.downvoted ?? 0) != 0 {
                        self.blog.downvoted = (self.blog.downvoted ?? 0) - 1
                    } else {
                        self.blog.downvoted = 0
                    }
                    self.isVoted = true
                    self.isDownVoted = false
                } else {
                    self.blog.downvoted = (self.blog.downvoted ?? 0) + 1
                    if (self.blog.upvoted ?? 0) != 0 {
                        self.blog.upvoted = (self.blog.upvoted ?? 0) - 1
                    } else {
                        self.blog.upvoted = 0
                    }
                    self.isVoted = false
                    self.isDownVoted = true
                }
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func deleteBlogVoting(isDeleteUpVote: Bool) {
        let parameter: [String: Any] = ["blog_id":self.blog.id ?? -1]
        var requestData: Data = Data()
        do {
            requestData = try JSONSerialization.data(withJSONObject: parameter, options: .prettyPrinted)
        } catch let error {
            print(error.localizedDescription)
            return
        }
        NetworkManager.shared.postDataWithAuth(endpoint: .deleteBlogVoting, params: requestData, type: DeleteBlogVotingResponseModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.isLoading = false
            case .failure(let error):
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                self.isVoted = false
                self.isDownVoted = false
                if isDeleteUpVote {
                    self.blog.upvoted = (self.blog.upvoted ?? 0) - 1
                } else {
                    self.blog.downvoted = (self.blog.downvoted ?? 0) - 1
                }
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func addBlogFavourite() {
        let parameter: [String: Any] = ["blog_id":self.blog.id ?? -1]
        var requestData: Data = Data()
        do {
            requestData = try JSONSerialization.data(withJSONObject: parameter, options: .prettyPrinted)
        } catch let error {
            print(error.localizedDescription)
            return
        }
        NetworkManager.shared.postDataWithAuth(endpoint: .addBlogFavourite, params: requestData, type: AddFavouriteBlogResponseModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.isLoading = false
            case .failure(let error):
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                if let favourite = model.data {
                    self.blog.blogFavouriteUsers = []
                    self.blog.blogFavouriteUsers?.append(favourite)
                }
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func deleteBlogFavourite() {
        let parameter: [String: Any] = ["blog_id":self.blog.id ?? -1]
        var requestData: Data = Data()
        do {
            requestData = try JSONSerialization.data(withJSONObject: parameter, options: .prettyPrinted)
        } catch let error {
            print(error.localizedDescription)
            return
        }
        NetworkManager.shared.postDataWithAuth(endpoint: .deleteBlogFavourite, params: requestData, type: AddFavouriteBlogResponseModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.isLoading = false
            case .failure(let error):
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                if let favourite = model.data {
                    self.blog.blogFavouriteUsers = self.blog.blogFavouriteUsers?.filter{ $0 == favourite}
                }
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
}

struct AddFavouriteBlogResponseModel: Codable {
    var statusCode: Int?
    var data: BlogFavouriteUser?
    var status: String?
    var message: String?
    var error: String?
}


struct CommentResponseModel: Codable {
    var statusCode: Int?
    var data: CommentDataResponseModel?
    var status: String?
    var message: String?
    var error: String?
}

struct DeleteCommentResponseModel: Codable {
    var statusCode: Int?
   // var status: String?
    var message: String?
   // var error: String?
}

struct CommentDataResponseModel: Codable {
    var blogsComment: [Comment]?
    var pagination: Pagination?
}

struct CommentPostResponseModel: Codable {
    var statusCode: Int?
    var data: Comment?
    var status: String?
    var message: String?
    var error: String?
}

struct DeleteBlogVotingResponseModel: Codable {
    var statusCode: Int?
    var status: String?
    var message: String?
    var error: String?
}
