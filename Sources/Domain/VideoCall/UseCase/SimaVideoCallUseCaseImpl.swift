//
//  SimaVideoCallUseCaseImpl.swift
//  RBThirdParties
//
//  Created by Rizvan Rzayev on 22.09.25.
//  Copyright © 2025 Rabitabank. All rights reserved.
//

import Foundation
import UIKit
import Common
import Domain

public final class SimaVideoCallUseCaseImpl: SimaVideoCallUseCase {
    private let repository: SimaVideoCallRepository
    
    public init(repository: SimaVideoCallRepository) {
        self.repository = repository
    }
    
    @discardableResult
    public func addMeetingWithProcess(
        flowType: String,
        transactionId: String,
        completion: @escaping (Result<Void, ErrorEntity>) -> Void
    ) -> Cancellable? {
        let deviceInfo = getDeviceInfo()
        let request = AddMeetingRequestEntity(
            flowType: flowType,
            transId: transactionId,
            location: deviceInfo.location,
            model: deviceInfo.model,
            brand: deviceInfo.brand,
            version: deviceInfo.version,
            isTest: deviceInfo.isTest
        )
        
        return repository.addMeetingWithProcess(request: request, completion: completion)
    }
    
    @discardableResult
    public func getMeetingStatus(
        transactionId: String,
        completion: @escaping (Result<MeetingStatusEntity, ErrorEntity>) -> Void
    ) -> Cancellable? {
        return repository.getMeetingStatus(transactionId: transactionId, completion: completion)
    }
    
    @discardableResult
    public func leaveMeeting(
        transactionId: String,
        completion: @escaping (Result<Void, ErrorEntity>) -> Void
    ) -> Cancellable? {
        let deviceInfo = getDeviceInfo()
        let request = LeaveMeetingRequestEntity(
            transId: transactionId,
            location: deviceInfo.location,
            model: deviceInfo.model,
            brand: deviceInfo.brand,
            version: deviceInfo.version,
            isTest: deviceInfo.isTest
        )
        
        return repository.leaveMeeting(request: request, completion: completion)
    }
    
    // MARK: - Private Helpers
    
    private func getDeviceInfo() -> (model: String, brand: String, version: String, location: String, isTest: Bool) {
        return (
            model: UIDevice.current.model,
            brand: "Apple",
            version: UIDevice.current.systemVersion,
            location: "",
            isTest: true
        )
    }
}

