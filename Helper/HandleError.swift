//
//  HandleError.swift
//  DIY Realty
//
//  Created by Jaydeep Patel on 26/05/25.
//

import Foundation

enum HTTPError: Error, Equatable {
    case badRequest           // 400
    case unauthorized         // 401
    case forbidden            // 403
    case notFound             // 404
    case conflict             // 409
    case internalServerError  // 500
    case serviceUnavailable   // 503
    case unknown(statusCode: Int)
    case noInternet
    case timeout
    case custom(message: String)

    var localizedDescription: String {
        switch self {
        case .badRequest:
            return "Bad request. Please try again."
        case .unauthorized:
            return "Session expired. Please log in again."
        case .forbidden:
            return "You don’t have permission to access this."
        case .notFound:
            return "Requested resource not found."
        case .conflict:
            return "Conflict occurred. Try again later."
        case .internalServerError:
            return "Server error. Please try again later."
        case .serviceUnavailable:
            return "Service is temporarily unavailable."
        case .noInternet:
            return "No internet connection."
        case .timeout:
            return "Request timed out."
        case .unknown(let statusCode):
            return "Unexpected error: \(statusCode)"
        case .custom(let message):
            return message
        }
    }
}


func mapStatusCodeToHTTPError(_ statusCode: Int) -> HTTPError {
    switch statusCode {
    case 400: return .badRequest
    case 401: return .unauthorized
    case 403: return .forbidden
    case 404: return .notFound
    case 409: return .conflict
    case 500: return .internalServerError
    case 503: return .serviceUnavailable
    default:  return .unknown(statusCode: statusCode)
    }
}

