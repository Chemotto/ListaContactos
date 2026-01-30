import UIKit

class ContactDetailViewController: UIViewController {
    private let contact: Contact

    init(contact: Contact) {
        self.contact = contact
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = contact.name
        view.backgroundColor = .systemBackground
        setupScrollContent()
        setupActionsButton()
    }

    private func setupScrollContent() {
        let scroll = UIScrollView()
        scroll.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scroll)

        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        scroll.addSubview(stack)

        let nameLabel = makeLabel("Nombre: \(contact.name)")
        let emailLabel = makeLabel("Email: \(contact.email)")
        let phoneLabel = makeLabel("Teléfono: \(contact.phone)")
        let websiteLabel = makeLabel("Web: \(contact.website)")
        let addressLabel = makeLabel("Dirección: \(contact.address.street), \(contact.address.city)")

        [nameLabel, emailLabel, phoneLabel, websiteLabel, addressLabel].forEach(stack.addArrangedSubview)

        NSLayoutConstraint.activate([
            scroll.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scroll.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scroll.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scroll.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            stack.topAnchor.constraint(equalTo: scroll.contentLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: scroll.frameLayoutGuide.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: scroll.frameLayoutGuide.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: scroll.contentLayoutGuide.bottomAnchor, constant: -24)
        ])
    }

    private func makeLabel(_ text: String) -> UILabel {
        let l = UILabel()
        l.text = text
        l.numberOfLines = 0
        return l
    }

    private func setupActionsButton() {
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Acciones", style: .plain, target: self, action: #selector(showActions))
    }

    @objc private func showActions() {
        let alert = UIAlertController(title: "Acciones", message: nil, preferredStyle: .actionSheet)
        alert.addAction(UIAlertAction(title: "Llamar", style: .default) { _ in
            self.confirm("¿Quieres llamar a \(self.contact.phone)?")
        })
        alert.addAction(UIAlertAction(title: "Enviar email", style: .default) { _ in
            self.confirm("¿Quieres enviar un email a \(self.contact.email)?")
        })
        alert.addAction(UIAlertAction(title: "Cancelar", style: .cancel))
        present(alert, animated: true)
    }

    private func confirm(_ message: String) {
        let alert = UIAlertController(title: "Confirmación", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
