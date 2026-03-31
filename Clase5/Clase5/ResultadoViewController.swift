//
//  ResultadoViewController.swift
//  Clase5
//
//  Created by XCODE on 30/03/26.
//

import UIKit

class ResultadoViewController: UIViewController {

    var lblResultado: UILabel!
    var nombre: String = ""
    var sexo: String = ""

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Resultado"
        view.backgroundColor = .white

        lblResultado = UILabel()
        lblResultado.font = UIFont.systemFont(ofSize: 22)
        lblResultado.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(lblResultado)

        NSLayoutConstraint.activate([
            lblResultado.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            lblResultado.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])

        if sexo.uppercased() == "H" {
            lblResultado.text = "Señor \(nombre)"
        } else if sexo.uppercased() == "M" {
            lblResultado.text = "Señora \(nombre)"
        } else {
            lblResultado.text = "Dato inválido"
        }
    }
}

