//
//  Network.swift
//  DIY Realty
//
//  Created by Jaydeep Patel on 22/07/25.
//

import Foundation
import UIKit
import Alamofire

protocol ReachNetworkDelegate: AnyObject {
    func dismissNoInternetAlert()
}

class NetworkReachability {
    
    static let shared = NetworkReachability()
    private let reachabilityManager = NetworkReachabilityManager()
    weak var delegate: ReachNetworkDelegate?
    private init() {} // Singleton pattern
    
    func startMonitoringforAlert() {
        reachabilityManager?.startListening { status in
                switch status {
                case .notReachable:
                    DispatchQueue.main.async {
                      
                    }
                default:
                    DispatchQueue.main.async { [self] in
                        self.dismissNoInternetAlert()
                        delegate?.dismissNoInternetAlert()
                    }
                }
            }
    }
    
    func startMonitoring() {
        reachabilityManager?.startListening { status in
                switch status {
                case .notReachable:
                    DispatchQueue.main.async {
                        self.showNoInternetAlert()
                    }
                default:
                    DispatchQueue.main.async {
                        self.dismissNoInternetAlert()
                    }
                }
            }
    }

    
    func dismissNoInternetAlert() {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let rootVC = windowScene.windows.first?.rootViewController else {
            return
        }
        
        if let topVC = getTopViewController(rootVC), topVC is NointernetVC {
            topVC.dismiss(animated: true, completion: nil)
        }
    }

    
    /// Check if network is available
    func isNetworkAvailable() -> Bool {
        return reachabilityManager?.isReachable ?? false
    }
    
    /// Show No Internet Alert using a modal view controller
    private func showNoInternetAlert() {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let rootVC = windowScene.windows.first?.rootViewController else {
            return
        }
        
        let storyboard = UIStoryboard(name: "Home", bundle: nil)
        if let secondVC = storyboard.instantiateViewController(withIdentifier: "NointernetVC") as? NointernetVC {
            secondVC.modalPresentationStyle = .custom
            
            // Set transitioning delegate properly
            if let topVC = getTopViewController(rootVC) {
                secondVC.transitioningDelegate = topVC as? UIViewControllerTransitioningDelegate
                topVC.present(secondVC, animated: true, completion: nil)
            }
        }
    }
    
    /// Get the top-most view controller to ensure the alert is presented correctly
    private func getTopViewController(_ rootViewController: UIViewController) -> UIViewController? {
        var topVC = rootViewController
        while let presentedVC = topVC.presentedViewController {
            topVC = presentedVC
        }
        return topVC
    }
}
