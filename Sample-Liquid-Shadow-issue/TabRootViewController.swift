//
//  TabRootViewController.swift
//  Sample-Liquid-Shadow-issue
//
//  Created by Lucas Mariani on 13/1/26.
//

import UIKit

final class TabRootViewController: UIViewController {

    private let barButtonSystemName: String
    private weak var blurEffectView: UIVisualEffectView?

    init(title: String, barButtonSystemName: String) {
        self.barButtonSystemName = barButtonSystemName
        super.init(nibName: nil, bundle: nil)
        self.title = title
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        setupRightBarButton()
        setupCustomBlurEffectView()
    }

    private func setupRightBarButton() {
        let button = UIBarButtonItem(image: UIImage(systemName: barButtonSystemName))
        navigationItem.setRightBarButton(button, animated: true)
    }

    private func setupCustomBlurEffectView() {
        let effect = UIBlurEffect(style: .systemMaterial)
        let blurView = UIVisualEffectView(effect: effect)
        blurView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(blurView)

        NSLayoutConstraint.activate([
            blurView.widthAnchor.constraint(equalToConstant: 250),
            blurView.heightAnchor.constraint(equalToConstant: 250),
            blurView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            blurView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])

        self.blurEffectView = blurView
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
