//
//  LeaveMeetingRequestDTO.swift
//  RBThirdParties
//
//  Created by Rizvan Rzayev on 22.09.25.
//  Copyright © 2025 Rabitabank. All rights reserved.
//

import Foundation
import RBKYCVideoCallDomain

public struct LeaveMeetingRequestDTO: Encodable {
    public let transId: String
    public let location: String
    public let model: String
    public let brand: String
    public let version: String
    public let isTest: Bool
    
    public init(
        transId: String,
        location: String,
        model: String,
        brand: String,
        version: String,
        isTest: Bool
    ) {
        self.transId = transId
        self.location = location
        self.model = model
        self.brand = brand
        self.version = version
        self.isTest = isTest
    }
    
    enum CodingKeys: String, CodingKey {
        case transId = "TransId"
        case location = "Location"
        case model = "Model"
        case brand = "Brand"
        case version = "Version"
        case isTest = "IsTest"
    }
}

extension LeaveMeetingRequestDTO {
    public func toDomain() -> LeaveMeetingRequestEntity {
        .init(
            transId: transId,
            location: location,
            model: model,
            brand: brand,
            version: version,
            isTest: isTest
        )
    }
}

