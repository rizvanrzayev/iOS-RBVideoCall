//
//  SimaVideoCallDIContainer.swift
//  RBThirdParties
//
//  Created by Rizvan Rzayev on 22.09.25.
//  Copyright © 2025 Rabitabank. All rights reserved.
//

import Common
import Foundation
import Networking
import RBKYCVideoCallData
import RBKYCVideoCallDomain
import RBKYCVideoCallPresentation

public final class SimaVideoCallDIContainer {
    public struct Dependencies {
        public let apiService: APIService
        public init(
            apiService: APIService
        ) {
            self.apiService = apiService
        }
    }

    private let dependencies: Dependencies

    public init(dependencies: Dependencies) {
        self.dependencies = dependencies
    }

    // MARK: - Repository

    func makeSimaVideoCallRepository() -> SimaVideoCallRepository {
        return SimaVideoCallRepositoryImpl(
            dataTransferService: dependencies.apiService
        )
    }

    // MARK: - UseCase

    func makeSimaVideoCallUseCase() -> SimaVideoCallUseCase {
        return SimaVideoCallUseCaseImpl(
            repository: makeSimaVideoCallRepository()
        )
    }

    // MARK: - ViewModel

    public func makeSimaVideoCallViewModel(
        navigation: SimaVideoCallRoutingInterface?
    ) -> SimaVideoCallViewModel {
        return SimaVideoCallViewModel(
            useCase: makeSimaVideoCallUseCase(),
            navigation: navigation
        )
    }

    // MARK: - Controller

    public func makeSimaVideoCallController(
        navigation: SimaVideoCallRoutingInterface?
    ) -> SimaVideoCallController {
        let viewModel = makeSimaVideoCallViewModel(navigation: navigation)
        return SimaVideoCallController(viewModel: viewModel)
    }
}
