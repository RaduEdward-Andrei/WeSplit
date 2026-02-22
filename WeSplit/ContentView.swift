//
//  ContentView.swift
//  WeSplit
//
//  Created by Radu Edward-Andrei on 19.02.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var checkAmount: Double = 0.0
    @State private var numberOfPeople: Int = 2
    @State private var tipPercentage: Int = 0
    @FocusState private var amountIsFocused: Bool
    
    private var tipAmount: Double {
        checkAmount * Double(tipPercentage) / 100
    }
    
    private var totalAmount: Double {
        checkAmount + tipAmount
    }
    
    private var totalAmountPerPerson: Double {
        totalAmount / Double(numberOfPeople)
    }
    
    private var currencyCode: String {
        Locale.current.currency?.identifier ?? "USD"
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Amount", value: $checkAmount, format: .currency(code: currencyCode))
                        .keyboardType(.decimalPad)
                        .focused($amountIsFocused)
                    
                    Picker("Number of people", selection: $numberOfPeople) {
                        ForEach(2..<100) { numberOfPersons in
                            Text("\(numberOfPersons) people").tag(numberOfPersons)
                        }
                    }
                }
                
                Section("How much do you want to tip?") {
                    Picker("Tip percentage", selection: $tipPercentage) {
                        ForEach(0..<101) { value in
                            Text("\(value)%").tag(value)
                        }
                        .pickerStyle(.navigationLink)
                    }
                }
                
                Section("Total amount") {
                    Text(totalAmount, format: .currency(code: currencyCode))
                        .foregroundStyle(tipPercentage == 0 ? .red : .primary)
                }
                
                Section("Amount to be paid per person") {
                    Text(totalAmountPerPerson, format: .currency(code: currencyCode))
                }
            }
            .navigationTitle("WeSplit")
            .toolbar {
                if amountIsFocused {
                    Button("Done") { amountIsFocused = false }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
