//
//  EditContactView.swift
//  ContactIt
//
//  Created by Sunil Sharma on 2026-03-21.
//

import SwiftUI

struct EditContactView: View {
    @Binding var contact: ContactData
    var onDelete: (UUID) -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var showDeleteAlert = false

        let icons = [
            "person.circle.fill",
            "heart.fill",
            "star.fill",
            "figure.hiking",
            "soccerball.inverse"
        ]
    var body: some View {
        
        VStack {
            Form {
                Section("Basic Info") {
                    TextField("Name", text: $contact.name)
                    TextField("Phone", text: $contact.phone)
                        .keyboardType(.phonePad)
                    TextField("Email", text: $contact.email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                }
                
                Section("Choose Icon") {
                    Picker("Icon", selection: $contact.icon) {
                        ForEach(icons, id: \.self) { icon in
                            Label(icon, systemImage: icon)
                                .tag(icon)
                        }
                    }
                }
                Section("Preview") {
                    HStack(spacing: 12) {
                        Image(systemName: contact.icon)
                            .font(.largeTitle)
                        
                        VStack(alignment: .leading) {
                            Text(contact.name.isEmpty ? "No Name" : contact.name)
                                .font(.headline)
                            
                            Text(contact.phone.isEmpty ? "No Phone" : contact.phone)
                                .font(.subheadline)
                                .foregroundStyle(.gray)
                            
                            if !contact.email.isEmpty {
                                Text(contact.email)
                                    .font(.subheadline)
                                    .foregroundStyle(.gray)
                            }
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                
            }
            .navigationTitle("Edit Contact")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        
                        dismiss()
                        
                    }
                    .disabled(checkContactDetails())
                }
                
            }
            
            Button(action: {
                showDeleteAlert = true
            }, label: {
                Text("Delete Contact")
                    .foregroundStyle(.red)
            })
            .alert("Delete Contact?", isPresented: $showDeleteAlert) {
                Button("Delete", role: .destructive) {
                    dismiss()
                    DispatchQueue.main.async {
                        onDelete(contact.id)
                    }
                }
                Button("Cancel", role: .cancel) { }
            } message: {
                Text("This will permanently remove the contact.")
            }
            Spacer()
        }
    }
    
    func checkContactDetails() -> Bool {
        let contactName = contact.name.isEmpty && contact.phone.isEmpty || contact.email.isEmpty && contact.icon.isEmpty
        
        return contactName ? true : false
    }
}

#Preview {
    EditContactView(
        contact: .constant(ContactData(name: "Sunil", phone: "838813239", icon: "person.fill", email: "sunil0093@gmail.com")),
        onDelete: { _ in }
    )
}
