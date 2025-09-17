//
//  APIManager.swift
//  DIY Realty
//
//  Created by Jaydeep Patel on 18/04/25.
//

import Foundation
import Alamofire

class APIManager {
    static let sharedInstance = APIManager()
    
    func requestGETURL(_ strURL: String, success:@escaping (NSDictionary) -> Void, failure:@escaping (Error) -> Void) {
        
        let authToken = UserDefaults.standard.string(forKey: "user_token") ?? ""
        
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(authToken)", // ✅ Use saved token
            "api-key": "DIY-ncp57w5t1yPC2o@x/fhur0&#&dkle458cu,r2v8q6r1u5.",
            "Accept": "application/json",
            "Accept-Language": "en"
        ]

        AF.request(strURL, headers: headers).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let json = value as? NSDictionary {
                    success(json)
                } else {
                    failure(NSError(domain: "Invalid response format", code: -1, userInfo: nil))
                }
            case .failure(let error):
                failure(error)
            }
        }
    }

    func requestPOSTURL(_ strURL: String, params: [String: Any]?, headers: [String: String]?, success:@escaping (NSDictionary) -> Void, failure:@escaping (Error, Data?) -> Void) {
        
        let authToken = UserDefaults.standard.string(forKey: "user_token") ?? ""

        let defaultHeaders: HTTPHeaders = [
            "Authorization": "Bearer \(authToken)",
            "api-key": "DIY-ncp57w5t1yPC2o@x/fhur0&#&dkle458cu,r2v8q6r1u5.",
            "Accept": "application/json",
            "Accept-Language": "en"
        ]

        print("Using Token: \(authToken)")

        var combinedHeaders = defaultHeaders
        if let customHeaders = headers {
            for (key, value) in customHeaders {
                combinedHeaders.add(name: key, value: value)
            }
        }

        AF.request(strURL, method: .post, parameters: params, encoding: URLEncoding.httpBody, headers: combinedHeaders).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let json = value as? NSDictionary {
                    success(json)
                } else {
                    failure(NSError(domain: "Invalid response format", code: -1, userInfo: nil), response.data)
                }
            case .failure(let error):
                failure(error, response.data)
            }
        }
    }
    
   


    
    func requestMultipartPOSTURL(
        _ strURL: String,
        params: [String: Any]?,
        headers: [String: String]?,
        fileDataArray: [Data]?,
        fileNames: [String],
        mimeType: String,
        fileKey: String, // Use "pictures[]" here
        success: @escaping (NSDictionary) -> Void,
        failure: @escaping (Error) -> Void
    ) {
        let authToken = UserDefaults.standard.string(forKey: "user_token") ?? ""

        let defaultHeaders: HTTPHeaders = [
            "Authorization": "Bearer \(authToken)",
            "api-key": "DIY-ncp57w5t1yPC2o@x/fhur0&#&dkle458cu,r2v8q6r1u5.",
            "Accept": "application/json",
            "Accept-Language": "en"
        ]

        var combinedHeaders = defaultHeaders
        if let customHeaders = headers {
            for (key, value) in customHeaders {
                combinedHeaders.add(name: key, value: value)
            }
        }

        AF.upload(
            multipartFormData: { multipartFormData in
                // Add parameters
                if let parameters = params {
                    for (key, value) in parameters {
                        if let stringValue = value as? String {
                            multipartFormData.append(Data(stringValue.utf8), withName: key)
                        } else if let numberValue = value as? NSNumber {
                            multipartFormData.append(Data("\(numberValue)".utf8), withName: key)
                        }
                    }
                }

                // Add multiple images
                if let fileDataArray = fileDataArray {
                    for (index, data) in fileDataArray.enumerated() {
                        let fileName = fileNames[index]
                        multipartFormData.append(data, withName: fileKey, fileName: fileName, mimeType: mimeType)
                    }
                }
            },
            to: strURL,
            method: .post,
            headers: combinedHeaders
        ).responseJSON { response in
            switch response.result {
            case .success(let value):
                if let json = value as? NSDictionary {
                    success(json)
                } else {
                    failure(NSError(domain: "Invalid response format", code: -1, userInfo: nil))
                }
            case .failure(let error):
                failure(error)
            }
        }
    }

}
