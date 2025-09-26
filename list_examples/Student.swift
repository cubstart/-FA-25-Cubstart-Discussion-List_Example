//
//  Student.swift
//  list_examples
//
//  Created by Dylan Chhum on 9/26/25.
//
import Foundation

struct Student: Identifiable {
    var id = UUID()
    var grade: Int
    var name: String
}
