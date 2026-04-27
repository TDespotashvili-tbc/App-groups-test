//
//  CounterViewModel.swift
//  App2
//
//  Created by TDespotashvili on 25.04.26.
//


import Combine
import SwiftUI

final class CounterViewModel: ObservableObject {
    @Published var count: Int = 0
    
    private let defaults = UserDefaults(suiteName: "group.com.despo.learning-app-group")
    private let key = "shared_counter"
    
    init() {
        load()
    }
    
    func load() {
        count = defaults?.integer(forKey: key) ?? 0
    }
    
    func increment() {
        count += 1
        defaults?.set(count, forKey: key)
    }
}


