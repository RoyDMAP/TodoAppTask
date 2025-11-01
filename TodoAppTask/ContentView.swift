//
//  ContentView.swift
//  TodoAppTask
//
//  Created by Roy Dimapilis on 11/1/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selection: String? = "homework"
    var body: some View {
            NavigationSplitView {
                List(selection: $selection) {
                    Section("My Tasks") {
                        NavigationLink(value: "homework") {
                            Label("Homework SDGKU", systemImage: "book.fill")
                        }
                    
                        NavigationLink(value: "groceries") {
                            Label("House Groceries", systemImage: "house.fill")
                        }
                    }
                    
                    Section("Account") {
                        NavigationLink(value: "profile") {
                            Label("Roy D", systemImage: "person.crop.circle.fill")
                        }
                    }
                }
                .listStyle(.sidebar)
                .navigationTitle("My TODO Tracker App")
            } detail: {
                switch selection {
                case "homework":
                    PlaceHolderView(title: "Homework SDGKU", icon: "books.vertical.fill")
                    
                case "groceries":
                    PlaceHolderView(title: "House Groceries", icon: "house.fill")
                    
                case "profile":
                    PlaceHolderView(title: "My Settings", icon: "person.crop.circle")
                    
                default:
                    ContentUnavailableView(
                        label: {
                            Text("Welcome")
                        },
                        description: {
                            Text("Select a group from the side bar to get started")
                        },
                        actions: {}
                    )
                    .symbolEffect(.bounce, options: .repeating)
                }
        }
    }
}

#Preview {
    ContentView()
}
