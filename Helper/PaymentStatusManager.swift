//
//  PaymentStatusManager.swift
//  DIY Realty
//
//  Created by Jaydeep Patel on 08/07/25.
//

import UIKit
class PaymentStatusManager {
    static let shared = PaymentStatusManager()
    
    private var timer: Timer?
    private var transactionId: String?

    private init() {}

    func startPolling(for transactionId: String) {
        self.transactionId = transactionId
        checkStatus()
    }

    func stopPolling() {
        timer?.invalidate()
        timer = nil
    }

    private func scheduleNextCheck() {
        timer = Timer.scheduledTimer(withTimeInterval: 60, repeats: false) { [weak self] _ in
            self?.checkStatus()
        }
    }

    private func checkStatus() {
        guard let txnId = transactionId else { return }

        let params: [String: Any] = [
            "merchant_transaction_id": txnId
        ]
        let url = Constants.baseURL + DIYEndPoint.checkstatus
        
        APIManager.sharedInstance.requestPOSTURL(url, params: params, headers: nil) { response in
            print("Payment Status Response: \(response)")
            do {
                let data = try JSONSerialization.data(withJSONObject: response, options: [])
                let model = try JSONDecoder().decode(PaymentStatusResponse.self, from: data)

                let state = model.data?.data?.state?.uppercased()
                
                switch state {
                case "COMPLETED":
                    self.stopPolling()

                case "FAILED":
                    self.stopPolling()

                case "PENDING":
                    self.scheduleNextCheck()

                default:
                    break
                }

            } catch {
                print("❌ Decode error: \(error)")
            }
        } failure: { error, _ in
            print("Network error: \(error)")
        }
    }
}
