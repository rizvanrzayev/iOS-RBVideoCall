//
//  SimaVideoCallRepositoryImpl.swift
//  RBThirdParties
//
//  Created by Rizvan Rzayev on 22.09.25.
//  Copyright © 2025 Rabitabank. All rights reserved.
//

import Common
import Data
import Domain
import Foundation
import Networking
import RBKYCVideoCallDomain

public final class SimaVideoCallRepositoryImpl {
    private let dataTransferService: APIService
    private let backgroundQueue: APIDispatchQueue
    private let errorHandler: ErrorHandleService

    public init(
        dataTransferService: APIService,
        backgroundQueue: APIDispatchQueue = DispatchQueue.global(qos: .userInitiated),
        errorHandler: ErrorHandleService = ErrorHandler()
    ) {
        self.dataTransferService = dataTransferService
        self.backgroundQueue = backgroundQueue
        self.errorHandler = errorHandler
    }
}

extension SimaVideoCallRepositoryImpl: SimaVideoCallRepository {
    @discardableResult
    public func addMeetingWithProcess(
        request: AddMeetingRequestEntity,
        completion: @escaping (Result<Void, ErrorEntity>) -> Void
    ) -> Cancellable? {
        let task = RepositoryTask()
        guard !task.isCancelled else { return nil }

        let requestDTO = AddMeetingRequestDTO(
            flowType: request.flowType,
            transId: request.transId,
            location: request.location,
            model: request.model,
            brand: request.brand,
            version: request.version,
            isTest: request.isTest
        )

        let endpoint = SimaVideoCallEndpoint.addMeetingWithProcess(request: requestDTO)
            .makeRequest(type: APIResponse<EmptyDTO>.self)

        task.networkTask = dataTransferService.request(
            with: endpoint,
            on: backgroundQueue
        ) { result in
            switch result {
            case .success(let response):
                completion(.success(()))
            case .failure(let error):
                let handledError = self.errorHandler.handle(error)
                completion(.failure(handledError))
            }
        }

        return task
    }

    @discardableResult
    public func leaveMeeting(
        request: LeaveMeetingRequestEntity,
        completion: @escaping (Result<Void, ErrorEntity>) -> Void
    ) -> Cancellable? {
        let task = RepositoryTask()
        guard !task.isCancelled else { return nil }

        let requestDTO = LeaveMeetingRequestDTO(
            transId: request.transId,
            location: request.location,
            model: request.model,
            brand: request.brand,
            version: request.version,
            isTest: request.isTest
        )

        let endpoint = SimaVideoCallEndpoint.leaveMeeting(request: requestDTO)
            .makeRequest(type: APIResponse<EmptyDTO>.self)

        task.networkTask = dataTransferService.request(
            with: endpoint,
            on: backgroundQueue
        ) { result in
            switch result {
            case .success(let response):
                completion(.success(()))
            case .failure(let error):
                let handledError = self.errorHandler.handle(error)
                completion(.failure(handledError))
            }
        }

        return task
    }

    @discardableResult
    public func getMeetingStatus(
        transactionId: String,
        completion: @escaping (Result<MeetingStatusEntity, ErrorEntity>) -> Void
    ) -> Cancellable? {
        let task = RepositoryTask()
        guard !task.isCancelled else { return nil }

        let endpoint = SimaVideoCallEndpoint.getMeetingStatus(transactionId: transactionId)
            .makeRequest(type: APIResponse<MeetingStatusDataDTO>.self)

        task.networkTask = dataTransferService.request(
            with: endpoint,
            on: backgroundQueue
        ) { result in
            switch result {
            case .success(let response):
                let status = response.data?.toDomain() ?? .unknown
                completion(.success(MeetingStatusEntity(status: status)))
            case .failure(let error):
                let handledError = self.errorHandler.handle(error)
                completion(.failure(handledError))
            }
        }

        return task
    }
}
