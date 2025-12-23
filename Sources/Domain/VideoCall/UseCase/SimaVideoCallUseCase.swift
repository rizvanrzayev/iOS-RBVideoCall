//
//  SimaVideoCallUseCase.swift
//  RBThirdParties
//
//  Created by Rizvan Rzayev on 22.09.25.
//  Copyright © 2025 Rabitabank. All rights reserved.
//

import Foundation
import Common
import Domain

public protocol SimaVideoCallUseCase {
    @discardableResult
    func addMeetingWithProcess(
        flowType: String,
        transactionId: String,
        completion: @escaping (Result<Void, ErrorEntity>) -> Void
    ) -> Cancellable?
    
    @discardableResult
    func getMeetingStatus(
        transactionId: String,
        completion: @escaping (Result<MeetingStatusEntity, ErrorEntity>) -> Void
    ) -> Cancellable?
    
    @discardableResult
    func leaveMeeting(
        transactionId: String,
        completion: @escaping (Result<Void, ErrorEntity>) -> Void
    ) -> Cancellable?
}

