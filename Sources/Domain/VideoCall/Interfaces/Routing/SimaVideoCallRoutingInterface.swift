//
//  SimaVideoCallRoutingInterface.swift
//  RBThirdParties
//
//  Created by Rizvan Rzayev on 22.09.25.
//  Copyright © 2025 Rabitabank. All rights reserved.
//

import Foundation
import Domain

public protocol SimaVideoCallRoutingInterface: AnyObject {
    func didEnd(with result: Result<Void, ErrorEntity>)
    func didFail(with error: ErrorEntity)
}

