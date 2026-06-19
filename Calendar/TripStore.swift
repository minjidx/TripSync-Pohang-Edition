//
//  TripStore.swift
//  Tripminji
//
//  Created by 지지 on 4/13/26.
//

import Foundation
import Combine

class TripStore: ObservableObject {
    @Published var selectedPlace: MyPlace? = nil
}
