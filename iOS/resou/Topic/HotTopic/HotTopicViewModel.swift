import Foundation

let PageSize = 10

class HotTopicViewModel {
    private(set) var topicsArray: [Topic] = []
    private(set) var usersOfTopic: [User] = []
    var dataLoadComletionHander: ((CustomError?) -> Void)?
    private(set) var currentPage = 0
    
    var topicType: TopicType = .HotTopic {
        didSet {
            resetData()
        }
    }
    
    func refreshData() {
        self.resetData()
        self.loadTopics()
    }
    
    private func resetData() {
        currentPage = 0
        topicsArray = []
        usersOfTopic = []
    }
    
    func loadTopics() {
        RequestManager.requestDecodableWithDecodableResponse(type: [Topic].self, webPath: topicType.webPath(page: currentPage), webParameters: nil) {[weak self] result in
            switch result {
            case .success(let topics):
                guard let t = topics else {return}
                self?.topicsArray.append(contentsOf: t)
                self?.loadUsersOfTopics(usersID: t.map{$0.UserID})
            case .failure(let error):
//                if topicType == .FollowedTopic {
//                    self?.topicsArray = []
//                    self?.dataLoadComletionHander?(nil) // need a specific error code from backend then it can be recogized to bypass
//                }else {
                self?.dataLoadComletionHander?(error)
//                }
            }
        }
    }
    
    private func loadUsersOfTopics(usersID: [Int]) {
        RequestManager.requestJsonWithDecodableResponse(type: [User].self, webPath: .getUsers, webParameters: .getUsers(usersID: usersID)) {[weak self] result in
            switch result {
            case .success(let users):
                self?.usersOfTopic.append(contentsOf: users ?? [])
                if let handler = self?.dataLoadComletionHander {
                    handler(nil)
                }
            case .failure(let error):
                self?.dataLoadComletionHander?(error)
            }
        
        }
    }
    
    func loadMore() {
        self.currentPage += 1
        self.loadTopics()
    }
}

enum TopicType {
    case HotTopic
    case FollowedTopic
    case LatestTopic
    
    func webPath(page: Int) -> WebPath {
        switch self {
        case .HotTopic:
            return .hotTopic(page: page, pageSize: PageSize)
        case .FollowedTopic:
            return .followedTopic(userID: ConfigurationManager.shared.myUserID!)
        case .LatestTopic:
            return .lastestTopic(page: page, pageSize: PageSize)
        }
    }
}

struct Pagination {
    var currentPage: Int
    var pageSize: Int
}
