//
//  DeviceService.swift
//  GSCore
//
//  Created by Noah Little on 22/4/2023.
//

import Foundation
@_implementationOnly import GSCoreC

public struct DeviceService {
    public init() { }
}

public extension DeviceService {
    func respring() {
        let action = GSCSBSRelaunchAction(
            reason: "RestartRenderServer",
            options: .fadeToBlackTransition,
            targetURL: nil
        )
        
        GSCFBSSystemService.shared().send([action], withResult: nil)
    }
}
