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

        let button = UIBarButtonItem(image: UIImage(systemName: self.barButtonSystemName))
        navigationItem.setRightBarButton(button, animated: true)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
