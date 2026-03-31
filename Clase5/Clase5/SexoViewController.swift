//
//  SexoViewController.swift
//  Clase5
//
//  Created by XCODE on 30/03/26.
//

import UIKit

import UIKit

class SexoViewController: UIViewController {

    var txtSexo: UITextField!
    var nombre: String = ""

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Sexo"
        view.backgroundColor = .white

        let lbl = UILabel()
        lbl.text = "Ingrese sexo (H/M)"
        lbl.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(lbl)

        txtSexo = UITextField()
        txtSexo.placeholder = "H o M"
        txtSexo.borderStyle = .roundedRect
        txtSexo.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(txtSexo)

        let btn = UIButton(type: .system)
        btn.setTitle("Siguiente", for: .normal)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(irResultado), for: .touchUpInside)
        view.addSubview(btn)

        NSLayoutConstraint.activate([
            lbl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            lbl.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 100),

            txtSexo.topAnchor.constraint(equalTo: lbl.bottomAnchor, constant: 20),
            txtSexo.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            txtSexo.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            txtSexo.heightAnchor.constraint(equalToConstant: 40),

            btn.topAnchor.constraint(equalTo: txtSexo.bottomAnchor, constant: 30),
            btn.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    @objc func irResultado() {
        guard let sexo = txtSexo.text, !sexo.isEmpty else { return }

        let resultadoVC = ResultadoViewController()
        resultadoVC.nombre = nombre
        resultadoVC.sexo = sexo

        navigationController?.pushViewController(resultadoVC, animated: true)
    }
}
