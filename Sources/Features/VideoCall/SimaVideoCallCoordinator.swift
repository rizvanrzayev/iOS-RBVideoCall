//
//  SimaVideoCallCoordinator.swift
//  RBThirdParties
//
//  Created by Rizvan Rzayev on 22.09.25.
//  Copyright © 2025 Rabitabank. All rights reserved.
//

import Common
import Foundation
import RBKYCVideoCallDomain
import RBKYCVideoCallPresentation
import UIKit
import Domain

@MainActor
public final class SimaVideoCallCoordinator: CoreCoordinator {
    public var children: [CoreCoordinator] = []
    weak public var parentCoordinator: CoreCoordinator?
    public var router: Routable
    private let diContainer: SimaVideoCallDIContainer

    public init(
        router: Routable,
        diContainer: SimaVideoCallDIContainer,
        parentCoordinator: CoreCoordinator? = nil
    ) {
        self.router = router
        self.diContainer = diContainer
        self.parentCoordinator = parentCoordinator
    }

    public func start() {
        Logger.start(name: String(describing: Self.self))
        let controller = diContainer.makeSimaVideoCallController(navigation: self)
        router.pushController(controller)
    }

    deinit {
        Logger.location()
    }
}

extension SimaVideoCallCoordinator: @preconcurrency SimaVideoCallRoutingInterface {
    public func didEnd(with result: Result<Void, ErrorEntity>) {
        switch result {
        case .success:
            router.popController()
            parentCoordinator?.childDidFinish(self)
        case .failure(let error):
            didFail(with: error)
        }
    }

    public func didFail(with error: ErrorEntity) {
        router.popController()
        parentCoordinator?.childDidFinish(self)
        // Error handling can be extended here if needed
    }
}
