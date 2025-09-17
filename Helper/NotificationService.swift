//
//  NotificationService.swift
//  DIY Realty
//
//  Created by Jaydeep Patel on 23/07/25.
//

import Foundation
import FirebaseMessaging

class NotificationService:UNNotificationServiceExtension {
    var contentHandler:((UNNotificationContent) -> Void)?
    var bestAttemptContent:UNMutableNotificationContent?
    
    override func didReceive(_ request: UNNotificationRequest, withContentHandler contentHandler: @escaping (UNNotificationContent) -> Void) {
        self.contentHandler = contentHandler
        bestAttemptContent = (request.content.mutableCopy() as? UNMutableNotificationContent)
        
        FIRMessagingExtensionHelper().populateNotificationContent(bestAttemptContent!, withContentHandler: contentHandler)
    }
    
    override func serviceExtensionTimeWillExpire() {
        if let contentHandler = contentHandler, let bestAttemptContent = bestAttemptContent {
            contentHandler(bestAttemptContent)
        }
    }
}
