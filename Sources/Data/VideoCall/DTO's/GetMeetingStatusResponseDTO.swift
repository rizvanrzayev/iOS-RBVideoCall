//
//  GetMeetingStatusResponseDTO.swift
//  RBThirdParties
//
//  Created by Rizvan Rzayev on 22.09.25.
//  Copyright © 2025 Rabitabank. All rights reserved.
//

import Foundation
import RBKYCVideoCallDomain
import Networking

// DTO for Status field in the Data section of APIResponse
// Response structure: {ResultCodes, Description, Data: {Status}}
public struct MeetingStatusDataDTO: Decodable {
    public let status: String?
    
    enum CodingKeys: String, CodingKey {
        case status = "Status"
    }
}

extension MeetingStatusDataDTO {
    public func toDomain() -> MeetingStatus {
        MeetingStatus(rawValue: status ?? "") ?? .unknown
    }
}

