//
//  TabRootViewController.swift
//  Sample-Liquid-Shadow-issue
//
//  Created by Lucas Mariani on 13/1/26.
//

import UIKit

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
        setupCustomGlassEffectView()
    }

    private func setupRightBarButton() {
        // Setting Native UIBarButtonItem on right side bar button.
        let button = UIBarButtonItem(image: UIImage(systemName: self.barButtonSystemName))
        navigationItem.setRightBarButton(button, animated: true)
    }

    private func setupCustomGlassEffectView() {
        // Configure Glass Effect
        let effect = UIGlassEffect(style: .regular)
        effect.tintColor = UIColor(named: "Bone") // Almost white to make the shadow glitch easier to visualize.
        effect.isInteractive = true

        // Visual Effect View configured with Glass Effect
        let glassEffectView = UIVisualEffectView(effect: effect)
        glassEffectView.translatesAutoresizingMaskIntoConstraints = false

        // Add Custom Glass Effect View
        view.addSubview(glassEffectView)

        NSLayoutConstraint.activate([
            glassEffectView.contentView.widthAnchor.constraint(equalToConstant: 250),
            glassEffectView.contentView.heightAnchor.constraint(equalToConstant: 250),
            glassEffectView.contentView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            glassEffectView.contentView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
