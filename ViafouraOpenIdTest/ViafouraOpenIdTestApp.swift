//
//  ViafouraOpenIdTestApp.swift
//  ViafouraOpenIdTest
//
//  Created by Michael Kushinski on 9/16/25.
//

import SwiftUI
@preconcurrency import ViafouraSDK

@main
struct ViafouraOpenIdTestApp: App {
    
    init() {
        ViafouraSDK.initialize(siteUUID: "replace", siteDomain: "replace")
        ViafouraSDK.setLoggingEnabled(true)
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}


