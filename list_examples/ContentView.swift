//
//  ContentView.swift
//  list_examples
//
//  Created by Dylan Chhum on 9/26/25.
//

import SwiftUI

struct ContentView: View {
    var students = ["Justiin", "Oski", "Dylan", "Pierce", "Brianna"]
    
    @State var counter = 0
    
    @State var sudents = [
        Student(grade: 0, name: "Justin"),
        Student(grade: 0, name: "Oski"),
        Student(grade: 0, name: "Dylan"),
        Student(grade: 0, name: "Pierce"),
        Student(grade: 0, name: "Brianna"),
        Student(grade: 0, name: "Justin")
    ]
 
    var body: some View {
        
        VStack {
            Text(sudents.max(by: {$0.grade < $1.grade})?.name ?? "No Grade")
                //Should have made this a zstack
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.blue)
                        .frame(width: 200, height: 50))
                    .padding()
                    .font(.largeTitle)
            List {
                ForEach(sudents, id: \.id) { student in
                    Button(action: {
                        if let index =
                            // Make sure that it is grabbing ids
                            // If it grabs name one of the justins will not be called 
                            sudents.firstIndex(where: { $0.id == student.id }) {
                            sudents[index].grade += 1
                        }
                    }) {
                        Text(student.name + ": \(student.grade)")
                            .foregroundStyle(.black)
                    }
                }
            }
        }
        
        
        
    }
}

#Preview {
    ContentView()
}
