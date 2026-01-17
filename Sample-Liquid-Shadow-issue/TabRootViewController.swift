//
//  TabRootViewController.swift
//  Sample-Liquid-Shadow-issue
//
//  Created by Lucas Mariani on 13/1/26.
//

import UIKit
import SwiftUI

final class TabRootViewController: UIViewController {

    private let barButtonSystemName: String

    init(title: String, barButtonSystemName: String) {
        self.barButtonSystemName = barButtonSystemName
        super.init(nibName: nil, bundle: nil)
        self.title = title
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        setupRightBarButton()
        setupGlassEffectContainer()
    }

    private func setupRightBarButton() {
        let button = UIBarButtonItem(image: UIImage(systemName: self.barButtonSystemName))
        navigationItem.setRightBarButton(button, animated: true)
    }

    private func setupGlassEffectContainer() {
        let boneColor = Color("Bone")
        let glassContentView = GlassEffectContainerView(tintColor: boneColor, width: 250, height: 250)
    
        let hostingController = UIHostingController(rootView: glassContentView)
        hostingController.view.backgroundColor = .clear
        hostingController.view.translatesAutoresizingMaskIntoConstraints = false
        
        addChild(hostingController)
        view.addSubview(hostingController.view)
        hostingController.didMove(toParent: self)
        
        NSLayoutConstraint.activate([
            hostingController.view.widthAnchor.constraint(equalToConstant: 250),
            hostingController.view.heightAnchor.constraint(equalToConstant: 250),
            hostingController.view.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            hostingController.view.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
