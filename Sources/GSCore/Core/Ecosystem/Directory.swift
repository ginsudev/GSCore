//
//  Directory.swift
//  GSCore
//
//  Created by Noah Little on 25/3/2023.
//

import Foundation

internal enum Directory {
    static let tweaks = "/Library/MobileSubstrate/DynamicLibraries".rootify
    /// Inside the jailbreak's folder on rootless.
    static let prefs = "/var/mobile/Library/Preferences".rootify
    /// Outside the jailbreak's folder, on rootless too.
    static let systemPrefs = "/var/mobile/Library/Preferences"
    static let framework = "/Library/Frameworks/GSCore.framework".rootify
    static let bundle = "/Library/Frameworks/GSCore.framework/Bundle.bundle".rootify
}
