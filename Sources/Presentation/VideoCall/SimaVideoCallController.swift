//
//  SimaVideoCallController.swift
//  RBThirdParties
//
//  Created by Rizvan Rzayev on 22.09.25.
//  Copyright © 2025 Rabitabank. All rights reserved.
//

import Foundation
import Common
import UIKit
import Components

public final class SimaVideoCallController: BaseViewController<SimaVideoCallViewModel> {
    // JitsiMeetView will be added when JitsiMeetSDK dependency is available
    // For now, using a placeholder view
    private var jitsiView: UIView?
    
    public override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        viewModel.startMeeting()
    }
    
    public override func configureView() {
        super.configureView()
        // JitsiMeetView setup will be added when dependency is available
        // For now, creating a placeholder view
        let placeholderView = UIView()
        placeholderView.backgroundColor = .black
        view.addSubview(placeholderView)
        jitsiView = placeholderView
    }
    
    public override func configureAnchors() {
        super.configureAnchors()
        // Fill superview with placeholder view
        if let jitsiView = jitsiView {
            jitsiView.translatesAutoresizingMaskIntoConstraints = false
            NSLayoutConstraint.activate([
                jitsiView.topAnchor.constraint(equalTo: view.topAnchor),
                jitsiView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                jitsiView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                jitsiView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
            ])
        }
    }
    
    public func joinMeeting() {
        // Jitsi meeting join logic will be implemented when JitsiMeetSDK is available
        // For now, this is a placeholder
        // When JitsiMeetSDK is available:
        // let options = viewModel.createJitsiOptions(transactionId: transactionId)
        // jitsiView.join(options)
    }
    
    public override func render(state: SimaVideoCallViewState) {
        switch state {
        case .loading:
            view.showRBLoader()
        case .loaded:
            view.hideRBLoader()
        case .meetingReady(let transactionId):
            // Join Jitsi meeting
            joinMeeting()
        case .error(let error):
            viewModel.navigation?.didFail(with: error)
        }
    }
}

