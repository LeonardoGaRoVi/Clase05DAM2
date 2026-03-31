import UIKit

import UIKit

import UIKit

class ViewController: UIViewController {

    var txtNombre: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Nombre"
        view.backgroundColor = .white

        let lbl = UILabel()
        lbl.text = "Ingrese nombre"
        lbl.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(lbl)

        txtNombre = UITextField()
        txtNombre.placeholder = "Nombre"
        txtNombre.borderStyle = .roundedRect
        txtNombre.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(txtNombre)

        let btn = UIButton(type: .system)
        btn.setTitle("Siguiente", for: .normal)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(irSiguiente), for: .touchUpInside)
        view.addSubview(btn)

        NSLayoutConstraint.activate([
            lbl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            lbl.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 100),

            txtNombre.topAnchor.constraint(equalTo: lbl.bottomAnchor, constant: 20),
            txtNombre.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            txtNombre.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            txtNombre.heightAnchor.constraint(equalToConstant: 40),

            btn.topAnchor.constraint(equalTo: txtNombre.bottomAnchor, constant: 30),
            btn.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    @objc func irSiguiente() {
        guard let nombre = txtNombre.text, !nombre.isEmpty else { return }

        let sexoVC = SexoViewController()
        sexoVC.nombre = nombre

        navigationController?.pushViewController(sexoVC, animated: true)
    }
}

