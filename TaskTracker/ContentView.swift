//
//  ContentView.swift
//  TaskTracker
//
//  Created by Douglas Jasper on 2025-10-15.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Task.createdAt, ascending: false)],
        animation: .default)
    private var tasks: FetchedResults<Task>

    @State private var newTaskTitle = ""

    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    TextField("New task...", text: $newTaskTitle)
                        .textFieldStyle(.roundedBorder)
                    Button("Add") {
                        addTask()
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(newTaskTitle.isEmpty)
                }
                .padding()

                List {
                    ForEach(tasks) { task in
                        Text(task.title ?? "")
                    }
                    .onDelete(perform: deleteTasks)
                }
                .listStyle(.insetGrouped)
            }
            .navigationTitle("Task Tracker")
        }
    }

    private func addTask() {
        withAnimation {
            let task = Task(context: viewContext)
            task.title = newTaskTitle
            task.createdAt = Date()
            do {
                try viewContext.save()
                newTaskTitle = ""
            } catch {
                print("Error saving: \(error.localizedDescription)")
            }
        }
    }

    private func deleteTasks(offsets: IndexSet) {
        withAnimation {
            offsets.map { tasks[$0] }.forEach(viewContext.delete)
            do {
                try viewContext.save()
            } catch {
                print("Error deleting: \(error.localizedDescription)")
            }
        }
    }
}

#Preview {
    ContentView()
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
