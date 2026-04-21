//
//  ContactDetailView.swift
//  ContactIt
//
//  Created by Sunil Sharma on 2026-03-21.
//

import SwiftUI

enum EditViewTabs {
    case details
    case voicemails
}

struct ContactDetailView: View {
    @Binding var contact: ContactData
    var onDelete: (UUID) -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var selectViewTab: EditViewTabs = .details
    var body: some View {
        NavigationStack {
            ZStack {
                
                LinearGradient(
                    gradient: .init(colors: [
                        Color(red: 227/255, green: 227/255, blue: 227/255),
                        Color(red: 69/255, green: 104/255, blue: 130/255),
                        Color(red: 27/255, green: 60/255, blue: 83/255)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                VStack(spacing: 20) {
                    
                    ScrollView {
                        ZStack {
                            Circle()
                                .frame(width: 200, height: 200)
                                .glassEffect(.clear)
                            
                            Image(systemName: contact.icon)
                                .resizable()
                                .frame(width: 100, height: 100)
                                .foregroundStyle(.white)
                                .padding()
                        }
                        
                        VStack {
                            
                            Text(contact.name)
                                .fontDesign(.rounded)
                                .font(.largeTitle)
                                .bold()
                                .foregroundStyle(.white)
                            
                            Text("+1 \(contact.phone)")
                                .fontDesign(.rounded)
                                .font(.title2)
                                .foregroundStyle(.white)
                            
                        }
                        Group {
                            HStack(spacing: 15) {
                                Button(action: {
                                    
                                }, label: {
                                    ZStack {
                                        Circle()
                                            .frame(width: 65, height: 65)
                                            .foregroundStyle(.clear)
                                        Image(systemName: "message.fill")
                                            .foregroundStyle(.white)
                                        
                                    }
                                })
                                .glassEffect(.clear)
                                Button(action: {
                                    
                                }, label: {
                                    ZStack {
                                        Circle()
                                            .frame(width: 65, height: 65)
                                            .foregroundStyle(.clear)
                                        Image(systemName: "phone.fill")
                                            .foregroundStyle(.white)
                                        
                                    }
                                })
                                .glassEffect(.clear)
                                Button(action: {
                                    
                                }, label: {
                                    ZStack {
                                        Circle()
                                            .frame(width: 65, height: 65)
                                            .foregroundStyle(.clear)
                                        Image(systemName: "video.fill")
                                        
                                            .foregroundStyle(.white)
                                        
                                    }
                                })
                                .glassEffect(.clear)
                                Button(action: {
                                    
                                }, label: {
                                    ZStack {
                                        Circle()
                                            .frame(width: 65, height: 65)
                                            .foregroundStyle(.clear)
                                        Image(systemName: "envelope.fill")
                                            .foregroundStyle(contact.email.isEmpty ? .gray : .white)
                                        
                                    }
                                })
                                .glassEffect(.clear)
                                .disabled(contact.email.isEmpty)
                                
                            }
                            .imageScale(.large)
                            
                            HStack {
                                Button(action: {
                                    selectViewTab = .details
                                }, label: {
                                    Text("Details")
                                        .foregroundStyle(.white)
                                })
                                Spacer()
                                Button(action: {
                                    selectViewTab = .voicemails
                                }, label: {
                                    Text("Voicemails")
                                        .foregroundStyle(.white)
                                    
                                })
                            }
                            .padding()
                            .frame(width: 200)
                            .glassEffect(.clear)
                            .padding()
                        }
                        Spacer()
                        switch selectViewTab {
                        case .details:
                            CallHistoryDetailsView()
                                .padding()
                        case .voicemails:
                            VoiceMailDetailView()
                        }
                        
                        Spacer()
                        
                    }
                    
                }
                
            }
            .toolbar(content: {
                ToolbarItem(content: {
                    NavigationLink(destination: {
                        EditContactView(contact: $contact, onDelete: { contactId in
                            onDelete(contactId)
                            dismiss()
                        })
                    }, label: {
                        Text("Edit")
                            .padding()
                    })
                    .glassEffect(.clear)
                    
                })
                
            })
        }
    }
}

#Preview {
    ContactDetailView(
        contact: .constant(ContactData(name: "Sunil", phone: "234-567-8901", icon: "heart.fill", email: "Sharma0021@gmail.com")),
        onDelete: { _ in }
    )
}
