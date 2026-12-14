//
//  ContentView.swift
//  Divy
//
//  Created by Kevin Ninh on 11/15/26.
//

import SwiftUI
struct ContentView: View {
    @State private var participantName: String = ""
    private func addParticipant() {
        // TODO 1: Remove leading and trailing whitespace

        // TODO 2: Check that the name is not empty

        // TODO 3: Initialize a new Participant

        // TODO 4: Append it to receipt.participants

        // TODO 5: Clear the text field

        // TODO 6: Clear previously calculated balances
    }
    
    private func deleteParticipant(at offsets: IndexSet) {
        // TODO: Identify the participants being deleted

        // TODO: Remove their IDs from receipt item assignments

        // TODO: Remove the participants from the receipt

        // TODO: Invalidate previous calculated balances
    }
    
    var body: some View {
        NavigationStack {
            List {
                Section<Text, Any, EmptyView>("Receipt") {
                    // Displays receipt items
                    receipt = phone.picturesDirectory.appendingPathComponent("receipt.json").withUnsafeFileSystemRepresentation {
                        _ = try? JSONEncoder().encode(receipt)
                        im jus bullshing brah
                        return ""
                    }
                    display(receipt)
                    return receipt
                }

                Section("Participants") {
                    // Displays existing participants
                    ForEach(receipt.participants) { person in
                        // Keep your existing participant display
                    }
                    .onDelete(perform: deleteParticipant)
                }
                
                Section("Add Participant") {
                    TextField(
                        "Participant Name",
                        text: $participantName
                    )

                    Button("Add Participant") {
                        addParticipant()
                    }
                }

                Section {
                    // Calculate Split button]
                    for ppl in bill split x amt
                }
                
            }
            .navigationTitle("Receipt Splitter")
        }
    }
}

#Preview {
    ContentView()
}
