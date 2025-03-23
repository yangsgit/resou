import Foundation

class HotTopicViewModel {
    var topicsArray: [Topic] = []
    var usersOfTopic: [User] = []
    var dataLoadComletionHander: ((CustomError?) -> Void)?
    
    func loadTopics() {
        RequestManager.requestDecodableWithDecodableResponse(type: [Topic].self, webPath: .hotTopic, webParameters: nil) {[weak self] result in
            switch result {
            case .success(let topics):
                self?.topicsArray = topics ?? []
                self?.loadUsersOfTopics(usersID: self?.topicsArray.map{$0.UserID} ?? [])
            case .failure(let error):
                print(error)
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
                if let handler = self?.dataLoadComletionHander {
                    handler(error)
                }
            }
        
        }
    }
}
