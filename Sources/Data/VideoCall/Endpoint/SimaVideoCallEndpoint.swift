//
//  SimaVideoCallEndpoint.swift
//  RBThirdParties
//
//  Created by Rizvan Rzayev on 22.09.25.
//  Copyright © 2025 Rabitabank. All rights reserved.
//

import Networking
import Data

enum SimaVideoCallEndpoint: EndpointInterface {
    case addMeetingWithProcess(request: AddMeetingRequestDTO)
    case leaveMeeting(request: LeaveMeetingRequestDTO)
    case getMeetingStatus(transactionId: String)
    
    public var basePath: String {
        return "sima/videocall/"
    }
    
    public var path: String {
        switch self {
        case .addMeetingWithProcess:
            return "addMeetingWithProcess"
        case .leaveMeeting:
            return "leaveMeeting"
        case .getMeetingStatus:
            return "getMeetingStatus"
        }
    }
    
    public var method: HTTPMethodType {
        switch self {
        case .addMeetingWithProcess, .leaveMeeting:
            return .post
        case .getMeetingStatus:
            return .get
        }
    }
    
    public var headerParameters: [String: String] {
        switch self {
        case .getMeetingStatus(let transactionId):
            return ["transactionId": transactionId]
        default:
            return [:]
        }
    }
    
    var bodyParametersEncodable: Encodable? {
        switch self {
        case .addMeetingWithProcess(let request):
            return request
        case .leaveMeeting(let request):
            return request
        case .getMeetingStatus:
            return nil
        }
    }
    
    var responseDecoder: ResponseDecoder {
        JSONResponseDecoder()
    }
    
    var mockFileName: String? { nil }
    
    func makeRequest<T>(type: T.Type) -> Endpoint<T> {
        return Endpoint(
            path: basePath + path,
            method: method,
            headerParameters: headerParameters,
            queryParameters: queryParameters,
            bodyParametersEncodable: bodyParametersEncodable,
            bodyParameters: bodyParameters,
            responseDecoder: responseDecoder
        )
    }
}

