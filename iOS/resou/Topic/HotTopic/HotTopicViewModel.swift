import Foundation

class HotTopicViewModel {
    var topicsArray: [Topic] = []
    var usersOfTopic: [User] = []
    var dataLoadComletionHander: ((CustomError?) -> Void)?
    var topicType: TopicType = .HotTopic
    
    func loadTopics(topicType: TopicType) {
        RequestManager.requestDecodableWithDecodableResponse(type: [Topic].self, webPath: topicType.webPath, webParameters: nil) {[weak self] result in
            switch result {
            case .success(let topics):
                self?.topicsArray = topics ?? []
                self?.loadUsersOfTopics(usersID: self?.topicsArray.map{$0.UserID} ?? [])
            case .failure(let error):
                if topicType == .FollowedTopic {
                    self?.topicsArray = []
                    self?.dataLoadComletionHander?(nil) // need a specific error code from backend then it can be recogized to bypass
                }else {
                    self?.dataLoadComletionHander?(error)
                }
            }
        }
    }
    
    private func loadUsersOfTopics(usersID: [Int]) {
        RequestManager.requestJsonWithDecodableResponse(type: [User].self, webPath: .getUsers, webParameters: .getUsers(usersID: usersID)) {[weak self] result in
            switch result {
            case .success(let users):
                self?.usersOfTopic = users ?? []
                if let handler = self?.dataLoadComletionHander {
                    handler(nil)
                }
            case .failure(let error):
                self?.dataLoadComletionHander?(error)
            }
        
        }
    }
}

enum TopicType {
    case HotTopic
    case FollowedTopic
    
    var webPath: WebPath {
        switch self {
        case .HotTopic:
            return .hotTopic(page: 0, pageSize: 100)
        case .FollowedTopic:
            return .followedTopic(userID: ConfigurationManager.shared.myUserID!)
        }
    }
}

struct Pagination {
    var currentPage: Int
    var pageSize: Int
}
