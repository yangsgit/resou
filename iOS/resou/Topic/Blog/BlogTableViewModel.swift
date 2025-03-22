//
//  BlogTableViewModel.swift
//  resou
//
//  Created by Yang Li on 4/3/24.
//

import Foundation

struct BlogTableViewModel {
    let topic: Topic
    var topicCellViewModel: TopicCellViewModel?
    var blogCellViewModel: [BlogCellViewModel]
    
    // load data
    func laodData() {
        
        // 1 load the user of the topic
        // 2 load the
        RequestManager.loadDecodable(type: [Blog].self, webPath: .blogs(topicID: topic.ID), webParameters: nil, completionHandler: {[weak self] result in
            switch result {
            case .success(let blogs):
                self?.blogs = blogs ?? []
            case .failure(let error):
                print(error)
            }
        })
        
        topicCellViewModel = TopicCellViewModel(topic: <#T##Topic#>, toppicUser: <#T##User#>)
        blogCellViewModel = BlogCellViewModel(model: <#T##Blog#>)
        
        vc.blogTableViewModel = BlogTableViewModel(topicCellViewModel: <#T##TopicCellViewModel#>, blogCellViewModel: <#T##BlogCellViewModel#>)
        
    }
}
