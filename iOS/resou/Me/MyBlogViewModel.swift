import Foundation

class MyBlogViewModel {
    var blogs: [MyBlogModel] = []
    
    func laodData() {
//        guard let userID = ConfigurationManager.shared.myUserID else {return}
//        RequestManager.requestDecodableWithDecodableResponse(type: [Blog].self, webPath: .topicsOfUser(userID: userID), webParameters: nil) {[weak self] result in
//            switch result {
//            case .success(let topics):
//                self?.topics = topics ?? []
//                self?.topicTableView.reloadData()
//
//            case .failure(let err):
//                self?.present(CustomAlert.warningAlert(title: "Failed to Load", description: err.description), animated: true)
//            }
//        }

    }
}

struct MyBlogModel: Decodable {
    let blog: Blog
    let topic: Topic
}
