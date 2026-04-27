//
//  ContentView.swift
//  App2
//
//  Created by TDespotashvili on 25.04.26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var vm = CounterViewModel()
    
    var body: some View {
        VStack(spacing: 20) {
            Text("App 2")
                .font(.title)
            
            Text("Shared count: \(vm.count)")
                .font(.largeTitle)
            
            Button("+1") {
                vm.increment()
            }
        }
        .onAppear {
            vm.load()
        }
    }
}
