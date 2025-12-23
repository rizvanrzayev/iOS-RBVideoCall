//
//  SimaVideoCallViewModel.swift
//  RBThirdParties
//
//  Created by Rizvan Rzayev on 22.09.25.
//  Copyright © 2025 Rabitabank. All rights reserved.
//

import Foundation
import Common
import Domain
import RBKYCVideoCallDomain

public enum SimaVideoCallViewState: BaseState {
    case loading
    case loaded
    case meetingReady(transactionId: String)
    case error(ErrorEntity)
}

public final class SimaVideoCallViewModel: BaseViewModel<SimaVideoCallViewState> {
    private let useCase: SimaVideoCallUseCase
    public weak var navigation: SimaVideoCallRoutingInterface?
    
    private var currentTransactionId: String?
    
    public init(
        useCase: SimaVideoCallUseCase,
        navigation: SimaVideoCallRoutingInterface?
    ) {
        self.useCase = useCase
        self.navigation = navigation
        super.init()
    }
    
    public func startMeeting(flowType: String = "DigitalAccount") {
        changeState(state: .loading)
        
        // Generate new transactionId
        let transactionId = UUID().uuidString
        currentTransactionId = transactionId
        
        // Call addMeetingWithProcess
        useCase.addMeetingWithProcess(flowType: flowType, transactionId: transactionId) { [weak self] result in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                self.changeState(state: .loaded)
                
                switch result {
                case .success:
                    self.changeState(state: .meetingReady(transactionId: transactionId))
                case .failure(let error):
                    self.changeState(state: .error(error))
                    self.navigation?.didFail(with: error)
                }
            }
        }
    }
    
    public func createJitsiOptions(transactionId: String) -> Any? {
        let rootUrl = "https://v-jitsi13.arksigner.com"
//        return JitsiMeetConferenceOptions.fromBuilder { (builder) in
//        builder.serverURL = URL(string: rootUrl)
//        builder.room = AppData.sharedInstance.currentTransId
//        builder.setAudioOnly(false)
//        builder.setAudioMuted(false)
//        builder.setVideoMuted(false)
//        builder.userInfo = userInfo
//        builder.setFeatureFlag("prejoinpage.enabled", withBoolean: false)
//        builder.setFeatureFlag("welcomepage.enabled", withValue: false)
//        builder.setFeatureFlag("add-people.enabled", withValue: false)
//        builder.setFeatureFlag("chat.enabled", withBoolean: false)
//        builder.setFeatureFlag("invite.enabled", withBoolean: false)
//        builder.setFeatureFlag("kick-out.enabled", withBoolean: false)
//        builder.setFeatureFlag("raise-hand.enabled", withBoolean: false)
//        builder.setFeatureFlag("video-share.enabled", withBoolean: false)
//        builder.setFeatureFlag("calendar.enabled", withBoolean: false)
//        builder.setFeatureFlag("meeting-password.enabled", withBoolean: false)
//        builder.setFeatureFlag("close-captions.enabled", withBoolean: false)
//        builder.setFeatureFlag("meeting-name.enabled", withBoolean: false)
//        builder.setFeatureFlag("pip.enabled", withBoolean: false)
//        builder.setFeatureFlag("server-url-change.enabled", withBoolean: false)
//        builder.setFeatureFlag("tile-view.enabled", withBoolean: false)
//        builder.setFeatureFlag("live-streaming.enabled", withBoolean: false)
//        builder.setFeatureFlag("toolbox.alwaysVisible", withBoolean: false)
//        builder.setFeatureFlag("toolbox.enabled", withBoolean: false)
//        builder.setFeatureFlag("security-options.enabled", withBoolean: false)

        // This will return JitsiMeetConferenceOptions when JitsiMeetSDK is available
        // For now, returning transactionId as placeholder
        // The actual implementation will be done when JitsiMeetSDK dependency is added
        return transactionId
    }
}

