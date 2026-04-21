//
//  SheetToAddContact.swift
//  MyFirstApp
//
//  Created by Sunil Sharma on 2026-03-20.
//

import SwiftUI

struct AddNewContact: View {
    @Binding var contacts: [ContactData]
    @State private var name: String = ""
    @State private var selectedIcon: String? = nil
    @State private var phone: String = ""
    @State private var email: String = ""
    @Environment(\.dismiss) private var dismiss

    let icons = [
        "person.circle.fill",
        "heart.fill",
        "star.fill",
        "figure.hiking",
        "soccerball.inverse"
    ]

    var body: some View {
        let isFormValid =
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        !phone.trimmingCharacters(in: .whitespaces).isEmpty &&
        selectedIcon != nil

        VStack(spacing: 20) {
            Picker("Select Icon", selection: $selectedIcon) {
                Text("Select Icon")
                    .tag(nil as String?)

                ForEach(icons, id: \.self) { icon in
                    Label(icon, systemImage: icon)
                        .tag(Optional(icon))
                }
            }
            .pickerStyle(.menu)

            TextField("Enter the name", text: $name)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 5)
                        .stroke(lineWidth: 2)
                        .foregroundStyle(.gray)
                )

            TextField("Enter the phone number", text: $phone)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 5)
                        .stroke(lineWidth: 2)
                        .foregroundStyle(.gray)
                )

            TextField("Enter the email", text: $email)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 5)
                        .stroke(lineWidth: 2)
                        .foregroundStyle(.gray)
                )

            Button {
                let newContact = ContactData(
                    name: name,
                    phone: phone,
                    icon: selectedIcon ?? "person.circle.fill",
                    email: email
                )
                contacts.append(newContact)
                dismiss()
            } label: {
                Text("Submit")
                    .foregroundStyle(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .foregroundStyle(isFormValid ? .blue : .gray)
                    )
            }
            .disabled(!isFormValid)

            Spacer()
        }
        .padding()
    }
}
#Preview {
    AddNewContact(contacts: .constant([ContactData(name: "", phone: "", icon: "", email: "")]))
}
