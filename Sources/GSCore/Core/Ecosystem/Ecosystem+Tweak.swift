//
//  Ecosystem+Tweak.swift
//  GSCore
//
//  Created by Noah Little on 12/5/2023.
//

import Foundation

public extension Ecosystem {
    enum Tweak {
        case androBar
        case dockSearch
        case dualclock2
        case dodo
        case ramUnderTime
        
        var dylibPath: String {
            "\(Directory.tweaks)/\(dylibName)"
        }
        
        var prefsPath: String {
            "\(prefsDirectory)/\(prefsName)"
        }
        
        /// Must match the folder each tweak saves its settings in. They only differ on rootless.
        var prefsDirectory: String {
            switch self {
            case .androBar, .dockSearch: return Directory.prefs
            case .dualclock2, .dodo: return Directory.systemPrefs
            // Has no settings, so there's never a file to find.
            case .ramUnderTime: return Directory.prefs
            }
        }
        
        var dylibName: String {
            switch self {
            case .androBar: return "AndroBar.dylib"
            case .dockSearch: return "DockSearch.dylib"
            case .dualclock2: return "DualClock2.dylib"
            case .dodo: return "Dodo.dylib"
            case .ramUnderTime: return "RAMUnderTime.dylib"
            }
        }
        
        var prefsName: String {
            switch self {
            case .androBar: return "androbar".pref
            case .dockSearch: return "docksearch".pref
            case .dualclock2: return "dualclock2".pref
            case .dodo: return "dodo".pref
            case .ramUnderTime: return "ramundertime".pref
            }
        }
    }
}

fileprivate extension String {
    var pref: Self {
        "com.ginsu." + self + ".plist"
    }
}
