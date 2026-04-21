//
//  ContentView.swift
//  ContactIt
//
//  Created by Sunil Sharma on 2026-03-21.
//

import SwiftUI

struct ContentView: View {
    @State private var contacts: [ContactData] = [
        ContactData(name: "John Smith", phone: "123-456-7890", icon: "person.circle.fill", email: ""),
        ContactData(name: "Sunil Sharma", phone: "567-789-0123", icon: "star.fill", email: "Sharmasunil90@gmail.com"),
        ContactData(name: "Khushhal", phone: "456-789-0123", icon: "heart.fill", email: "ksharma889@yahoo.com")
    ]
    @State private var searchContact: String = ""
    @State private var addNewContact = false
    
    private var filteredIndices: [Int] {
        let trimmedSearch = searchContact.trimmingCharacters(in: .whitespacesAndNewlines)
        
        let matchingIndices: [Int]
        
        if trimmedSearch.isEmpty {
            matchingIndices = Array(contacts.indices)
        } else {
            let query = trimmedSearch.lowercased()
            matchingIndices = contacts.indices.filter { index in
                let contact = contacts[index]
                return contact.name.lowercased().contains(query)
                    || contact.phone.lowercased().contains(query)
                    || contact.email.lowercased().contains(query)
            }
        }
        
        return matchingIndices.sorted {
            contacts[$0].name.localizedCaseInsensitiveCompare(contacts[$1].name) == .orderedAscending
        }
    }
    @State private var changeColorScheme: Bool = false
    
    var body: some View {
        NavigationStack {
            VStack  {
                
                List {
                    if contacts.isEmpty {
                        VStack(spacing: 8) {
                            Image(systemName: "magnifyingglass")
                                .font(.title2)
                                .foregroundStyle(.secondary)
                            
                            Text("No contacts yet")
                                .font(.headline)
                            
                            Text("Tap the '+' button to add new contact.")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 32)
                    }
                   else  if filteredIndices.isEmpty {
                        VStack(spacing: 8) {
                            Image(systemName: "magnifyingglass")
                                .font(.title2)
                                .foregroundStyle(.secondary)
                            
                            Text("No Results")
                                .font(.headline)
                            
                            Text("Try a different name, phone, or email.")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 32)
                    } else {
                        ForEach(filteredIndices, id: \.self) { index in
                            let contact = $contacts[index]
                            NavigationLink {
                                ContactDetailView(contact: contact, onDelete: { contactId in
                                    contacts.removeAll { $0.id == contactId }
                                })
                            } label: {
                                HStack(spacing: 12) {
                                    Image(systemName: contact.wrappedValue.icon)
                                        .font(.title2)
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(contact.wrappedValue.name)
                                            .font(.headline)
                                        
                                        Text(contact.wrappedValue.phone)
                                            .font(.subheadline)
                                            .foregroundStyle(.gray)
                                    }
                                }
                                .padding(.vertical, 4)
                            }
                            
                        }
                        .onDelete(perform: deleteContact)
                    }
                }
                .searchable(text: $searchContact, placement: .toolbar, prompt: "Search")
                .navigationTitle("ContactIt")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        
                        Button {
                            withAnimation(.easeInOut, {
                                changeColorScheme.toggle()
                            })
                            
                        } label: {
                            Image(systemName: changeColorScheme ? "moon" : "sun.max.fill")
                            
                        }
                    }
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            withAnimation(.easeInOut, {
                                addNewContact = true
                            })
                           
                        } label: {
                            Image(systemName: "plus")
                        }
                    }
                    
                }
                .sheet(isPresented: $addNewContact) {
                    AddNewContact(contacts: $contacts)
                }
            }
        }
        .colorScheme(changeColorScheme ? .dark : .light)
        
        
    }
    
    func deleteContact(at offsets: IndexSet) {
        let indicesToDelete = offsets.map { filteredIndices[$0] }
        contacts.remove(atOffsets: IndexSet(indicesToDelete))
    }
}
#Preview {
    ContentView()
}
