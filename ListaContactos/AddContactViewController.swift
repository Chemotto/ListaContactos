import UIKit

class AddContactViewController: UIViewController {
    var onSave: ((Contact) -> Void)?

    private let nameField = UITextField()
    private let emailField = UITextField()
    private let phoneField = UITextField()
    private let websiteField = UITextField()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Nuevo contacto"
        view.backgroundColor = .systemBackground
        setupNav()
        setupForm()
    }

    private func setupNav() {
        navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .cancel, target: self, action: #selector(cancel))
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .save, target: self, action: #selector(save))
    }

    private func setupForm() {
        [nameField, emailField, phoneField, websiteField].forEach { field in
            field.borderStyle = .roundedRect
            field.autocapitalizationType = .none
            field.autocorrectionType = .no
        }
        nameField.placeholder = "Nombre"
        emailField.placeholder = "Email"
        phoneField.placeholder = "Teléfono"
        websiteField.placeholder = "Web"

        let stack = UIStackView(arrangedSubviews: [nameField, emailField, phoneField, websiteField])
        stack.axis = .vertical
        stack.spacing = 12
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24)
        ])
    }

    @objc private func cancel() {
        dismiss(animated: true)
    }

    @objc private func save() {
        guard let name = nameField.text, !name.isEmpty,
              let email = emailField.text, !email.isEmpty else {
            let alert = UIAlertController(title: "Faltan datos", message: "Nombre y Email son obligatorios.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }

        let phone = phoneField.text ?? ""
        let website = websiteField.text ?? ""

        // Crear un contacto local con un id temporal negativo
        let newContact = Contact(
            id: Int.random(in: -10000..<0),
            name: name,
            username: name.replacingOccurrences(of: " ", with: "").lowercased(),
            email: email,
            phone: phone,
            website: website,
            address: Address(street: "", suite: "", city: "", zipcode: "")
        )

        onSave?(newContact)
        dismiss(animated: true)
    }
}
