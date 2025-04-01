import Foundation

class BlogTableViewModel {
    let topic: Topic
    var topicUser: User?
    var isMyTopic: Bool

    init(topic: Topic, topicUser: User?, isMy: Bool = false) {
        self.topic = topic
        self.topicUser = topicUser
        self.isMyTopic = isMy
    }
    
    var blogs: [Blog] = []
    var blogUsers: [User] = []
    var loadDataCompletionHandler: ((CustomError?) -> Void)?
    
    // load data
    func startToloadBlogs() {
        
        // 1 load the blogs of the topic
        // 2 load the users of blogs
        RequestManager.requestDecodableWithDecodableResponse(type: [Blog].self, webPath: .blogs(topicID: topic.ID), webParameters: nil, completionHandler: {[weak self] result in
            switch result {
            case .success(let blogs):
                self?.blogs = blogs ?? []
                self?.loadUsers()
            case .failure(let error):
                if let handler = self?.loadDataCompletionHandler {
                    handler(error)
                }
            }
        })
    }
    
    
    private func loadUsers() {
        let usersID = blogs.map{$0.UserID}
        
        RequestManager.requestJsonWithDecodableResponse(type: [User].self, webPath: .getUsers, webParameters: .getUsers(usersID: usersID)) {[weak self] result in
            switch result {
            case .success(let users):
                self?.blogUsers = users ?? []
                if let handler = self?.loadDataCompletionHandler {
                    handler(nil)
                }
            case .failure(let error):
                if let handler = self?.loadDataCompletionHandler {
                    handler(error)
                }
            }
        
        }

    }
    
}
