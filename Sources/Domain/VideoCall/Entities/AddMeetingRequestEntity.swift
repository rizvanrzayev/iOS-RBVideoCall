//
//  AddMeetingRequestEntity.swift
//  RBThirdParties
//
//  Created by Rizvan Rzayev on 22.09.25.
//  Copyright © 2025 Rabitabank. All rights reserved.
//

import Foundation

public struct AddMeetingRequestEntity {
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
}

