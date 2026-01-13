//
//  MainTabBarController.swift
//  Sample-Liquid-Shadow-issue
//
//  Created by Lucas Mariani on 13/1/26.
//

import UIKit

final class MainTabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        let viewControllers = [
            makeNavController(
                title: "First",
                tabImageName: "1.circle",
                barButtonImageName: "ellipsis.circle"
            ),
            makeNavController(
                title: "Second",
                tabImageName: "2.circle",
                barButtonImageName: "slider.horizontal.3"
            ),
            makeNavController(
                title: "Third",
                tabImageName: "3.circle",
                barButtonImageName: "magnifyingglass"
            )
        ]

        self.setViewControllers(viewControllers, animated: false)
    }

    private func makeNavController(title: String, tabImageName: String, barButtonImageName: String) -> UINavigationController {
        let rootViewController = TabRootViewController(title: title, barButtonSystemName: barButtonImageName)
        let navController = UINavigationController(rootViewController: rootViewController)
        navController.tabBarItem = UITabBarItem(
            title: title,
            image: UIImage(systemName: tabImageName),
            selectedImage: UIImage(systemName: tabImageName + ".fill")
        )
        return navController
    }
}
