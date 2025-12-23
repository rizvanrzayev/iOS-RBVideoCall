//
//  AddMeetingRequestDTO.swift
//  RBThirdParties
//
//  Created by Rizvan Rzayev on 22.09.25.
//  Copyright © 2025 Rabitabank. All rights reserved.
//

import Foundation
import RBKYCVideoCallDomain

public struct AddMeetingRequestDTO: Encodable {
    public let flowType: String
    public let transId: String
    public let location: String
    public let model: String
    public let brand: String
    public let version: String
    public let isTest: Bool
    
    public init(
        flowType: String,
        transId: String,
        location: String,
        model: String,
        brand: String,
        version: String,
        isTest: Bool
    ) {
        self.flowType = flowType
        self.transId = transId
        self.location = location
        self.model = model
        self.brand = brand
        self.version = version
        self.isTest = isTest
    }
    
    enum CodingKeys: String, CodingKey {
        case flowType = "FlowType"
        case transId = "TransId"
        case location = "Location"
        case model = "Model"
        case brand = "Brand"
        case version = "Version"
        case isTest = "IsTest"
    }
}

extension AddMeetingRequestDTO {
    public func toDomain() -> AddMeetingRequestEntity {
        .init(
            flowType: flowType,
            transId: transId,
            location: location,
            model: model,
            brand: brand,
            version: version,
            isTest: isTest
        )
    }
}

