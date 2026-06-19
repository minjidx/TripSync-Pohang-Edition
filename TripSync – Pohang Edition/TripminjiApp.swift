//
//  TripminjiApp.swift
//  Tripminji
//
//  Created by 지지 on 4/7/26.
//

import SwiftUI

@main
struct TripminjiApp: App {
    
//    @EnvironmentObject var store: TripStore
    @StateObject private var store = TripStore()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
            //TestView()
                .environmentObject(store)
        }
    }
}
