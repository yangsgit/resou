import Foundation

class BlogTableViewModel {
    let topic: Topic
    var topicUser: User?
    var isMyTopic: Bool
    
    private(set) var currentPage = 0

    init(topic: Topic, topicUser: User?, isMy: Bool = false) {
        self.topic = topic
        self.topicUser = topicUser
        self.isMyTopic = isMy
    }
    
    var blogs: [Blog] = []
    var blogUsers: [User] = []
    var thumbUPs: [ThumbUp] = [] // my thumb ups
    var thumbCount: [Blog: Int] = [:]

    var loadDataCompletionHandler: ((CustomError?) -> Void)?
        
    func thumbUpTapped(thumbUp: ThumbUp, added: Bool) {
        if added {
            if !(self.thumbUPs.contains{$0.BlogID == thumbUp.BlogID} ) {
                self.thumbUPs.append(thumbUp)
            }
            if let blog = blogs.first(where: {$0.ID == thumbUp.BlogID}) {
                let count = thumbCount[blog]
                thumbCount[blog] = (count ?? 0) + 1
            }
            
        }else {
            self.thumbUPs.removeAll(where: { thumb in
                thumb.BlogID == thumbUp.BlogID
            })
            if let blog = blogs.first(where: {$0.ID == thumbUp.BlogID}) {
                let count = thumbCount[blog]
                thumbCount[blog] = (count ?? 1) - 1
            }
            
        }
    }
    
    func loadMoreBlogs() {
        currentPage += 1
        startToloadBlogs()
    }
    
    // load data
    func startToloadBlogs() {
        
        // 1 load the blogs of the topic
        // 2 load the users of blogs
        RequestManager.requestDecodableWithDecodableResponse(type: [Blog].self, webPath: .blogs(topicID: topic.ID, page: currentPage, pageSize: PageSize), webParameters: nil, completionHandler: {[weak self] result in
            switch result {
            case .success(let blogs):
                self?.blogs.append(contentsOf: blogs ?? [])
                self?.loadUsers()
                self?.loadThumbUp(blogs: blogs ?? [])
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
    
    private func loadThumbUp(blogs: [Blog]) {
        if ConfigurationManager.shared.myUserID != nil {
            
            // Check which blog I thumb up
            RequestManager.requestJsonWithDecodableResponse(type: [ThumbUp].self, webPath: .thumbUpCheck, webParameters: .thumbUpCheck(blogID: blogs.map{$0.ID})) {[weak self] result in
                switch result {
                case .success(let thumbupArray):
                    self?.thumbUPs.append(contentsOf: thumbupArray ?? [])
                    if let handler = self?.loadDataCompletionHandler {
                        handler(nil)
                    }
                case .failure(let error):
                    if let handler = self?.loadDataCompletionHandler {
//                        handler(error)
                    }
                }
            }
            
            // Got thumb up count for each blog
            RequestManager.requestDataWithJsonResponse(webPath: .thumbUpCount, webParameters: .thumbUpCount(blogID: blogs.map{$0.ID})) {[weak self] error, dict in
                if let d = dict as? [String: Int] {
                    var blogUpCount: [Blog: Int] = [:]
                    for (key, value) in d {
                        if let blog = self?.blogs.filter({$0.ID == Int(key)}).first {
                            blogUpCount[blog] = value
                        }
                    }
                    self?.thumbCount = blogUpCount
                    if let handler = self?.loadDataCompletionHandler {
                        handler(nil)
                    }
                }
            }
        }

    }
    
}
