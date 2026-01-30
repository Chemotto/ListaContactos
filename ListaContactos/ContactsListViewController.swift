import UIKit

class ContactsListViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    private let tableView = UITableView()
    private let service = ContactService()
    private var contacts: [Contact] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Contactos"
        view.backgroundColor = .systemBackground
        setupTable()
        setupMenu()
        fetch()
    }

    private func setupTable() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.frame = view.bounds
        tableView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(tableView)
    }

    private func setupMenu() {
        if #available(iOS 14.0, *) {
            let logout = UIAction(title: "Cerrar sesión", image: UIImage(systemName: "rectangle.portrait.and.arrow.right")) { [weak self] _ in
                self?.logout()
            }
            let about = UIAction(title: "Acerca de", image: UIImage(systemName: "info.circle")) { [weak self] _ in
                self?.showAbout()
            }
            let refresh = UIAction(title: "Actualizar", image: UIImage(systemName: "arrow.clockwise")) { [weak self] _ in
                self?.fetch()
            }
            navigationItem.rightBarButtonItem = UIBarButtonItem(systemItem: .add, primaryAction: nil, menu: UIMenu(children: [refresh, about, logout]))
        } else {
            navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Menú", style: .plain, target: self, action: #selector(oldMenu))
        }
    }

    @objc private func oldMenu() {
        let alert = UIAlertController(title: "Menú", message: nil, preferredStyle: .actionSheet)
        alert.addAction(UIAlertAction(title: "Actualizar", style: .default) { _ in self.fetch() })
        alert.addAction(UIAlertAction(title: "Acerca de", style: .default) { _ in self.showAbout() })
        alert.addAction(UIAlertAction(title: "Cerrar sesión", style: .destructive) { _ in self.logout() })
        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        present(alert, animated: true)
    }

    private func fetch() {
        service.fetchContacts { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let contacts):
                    self?.contacts = contacts
                    self?.tableView.reloadData()
                case .failure(let error):
                    let alert = UIAlertController(title: "Error", message: error.localizedDescription, preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "OK", style: .default))
                    self?.present(alert, animated: true)
                }
            }
        }
    }

    private func logout() {
        UserDefaults.standard.removeObject(forKey: "currentUsername")
        navigationController?.popToRootViewController(animated: true)
    }

    private func showAbout() {
        let vc = AboutViewController()
        navigationController?.pushViewController(vc, animated: true)
    }

    // MARK: Table
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { contacts.count }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let c = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let contact = contacts[indexPath.row]
        var config = c.defaultContentConfiguration()
        config.text = contact.name
        config.secondaryText = contact.email
        c.contentConfiguration = config
        c.accessoryType = .disclosureIndicator
        return c
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let detail = ContactDetailViewController(contact: contacts[indexPath.row])
        navigationController?.pushViewController(detail, animated: true)
    }
}
