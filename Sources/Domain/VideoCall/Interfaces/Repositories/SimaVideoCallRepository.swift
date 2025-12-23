//
//  SimaVideoCallRepository.swift
//  RBThirdParties
//
//  Created by Rizvan Rzayev on 22.09.25.
//  Copyright © 2025 Rabitabank. All rights reserved.
//

import Foundation
import Common
import Domain

public protocol SimaVideoCallRepository {
    @discardableResult
    func addMeetingWithProcess(
        request: AddMeetingRequestEntity,
        completion: @escaping (Result<Void, ErrorEntity>) -> Void
    ) -> Cancellable?
    
    @discardableResult
    func leaveMeeting(
        request: LeaveMeetingRequestEntity,
        completion: @escaping (Result<Void, ErrorEntity>) -> Void
    ) -> Cancellable?
    
    @discardableResult
    func getMeetingStatus(
        transactionId: String,
        completion: @escaping (Result<MeetingStatusEntity, ErrorEntity>) -> Void
    ) -> Cancellable?
}

