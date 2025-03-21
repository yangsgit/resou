import UIKit

enum TableRow: Int {
    case profile
    case userName
    case createTopic
    case myTopic
    case logout
    case rowNumber
}

class MeTableViewController: UITableViewController {
    
    @IBOutlet weak var profileButton: UIButton!
    
    let authManager = AuthenticationManager.shared
    var viewModel = MeAuthViewModel()
    var imagePicker: ImagePickerManager?
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        showLoginIfNotAuthenticated()
        self.profileButton.setImage(viewModel.profileImage, for: .normal)
    }
    
    override func viewDidAppear(_ animated: Bool) {

    }
    
    @IBAction func ProfileTapped(_ sender: UIButton) {
        // open action view and take photo or select photo
        self.imagePicker = ImagePickerManager(viewController: self) { [weak self] image in
            self?.profileButton.setImage(image, for: .normal)
            if let id = self?.viewModel.storeProfileImagePicked(image: image), let userID = ConfigurationManager.shared.myUserID {

                RequestManager.uploadImage(userID: userID, images: [image: id]) { error, dict in
                    if error != nil {
                        let alert = CustomAlert.warningAlert(title: "Failed to upload image", description: error!.description)
                        self?.present(alert, animated: true)
                    }
                    
                    else {
                        RequestManager.loadDecodable(type: User.self, webPath: .updatePortrait(portraitID: id), webParameters: nil) { result in
                            switch result {
                            case .success(let user):
                                print(user)
                            case .failure(let err):
                                print(err)
                            }
                        }
                        
                    }
                }
            }
        }
        imagePicker?.showActionSheet(title: "Update Profile", message: nil)
    }
    

    // MARK: - Table view data source
    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return TableRow.rowNumber.rawValue
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        switch indexPath.row {
        case TableRow.logout.rawValue:
            viewModel.logout()
            showLoginIfNotAuthenticated()
        default:
            () // do nothing
        }
    }
    
    func showLoginIfNotAuthenticated() {
        if !authManager.isAuthenticated {
            let auth = AppCoordinator.shared.authController
            self.navigationController?.pushViewController(auth, animated: false)
            auth.navigationItem.hidesBackButton = true
        }
    }
    
    /*
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "reuseIdentifier", for: indexPath)

        // Configure the cell...

        return cell
    }
    */

    /*
    // Override to support conditional editing of the table view.
    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the specified item to be editable.
        return true
    }
    */

    /*
    // Override to support editing the table view.
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            // Delete the row from the data source
            tableView.deleteRows(at: [indexPath], with: .fade)
        } else if editingStyle == .insert {
            // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
        }    
    }
    */

    /*
    // Override to support rearranging the table view.
    override func tableView(_ tableView: UITableView, moveRowAt fromIndexPath: IndexPath, to: IndexPath) {

    }
    */

    /*
    // Override to support conditional rearranging of the table view.
    override func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the item to be re-orderable.
        return true
    }
    */

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
