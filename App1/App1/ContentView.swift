//
//  ContentView.swift
//  App1
//
//  Created by TDespotashvili on 25.04.26.
//


import SwiftUI

struct ContentView: View {
    @StateObject private var vm = CounterViewModel()
    
    var body: some View {
        VStack(spacing: 20) {
            Text("App 1")
                .font(.title)
            
            Text("\(vm.count)")
                .font(.largeTitle)
            
            Button("Increment") {
                vm.increment()
            }
        }
        .onAppear {
            vm.load()
        }
    }
}