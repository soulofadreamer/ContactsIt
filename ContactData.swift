//
//  ContactData.swift
//  ContactIt
//
//  Created by Sunil Sharma on 2026-03-21.
//

import Foundation

struct ContactData: Identifiable {
    let id = UUID()
    var name: String
    var phone: String
    var icon: String
    var email: String

    
}

struct CallHistoryData: Identifiable {
    let id = UUID()
    var date: String
    var time: String
}
