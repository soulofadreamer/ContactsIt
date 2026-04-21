//
//  CallHistoryDetailsView.swift
//  ContactIt
//
//  Created by Sunil Sharma on 2026-03-21.
//

import SwiftUI

struct CallHistoryDetailsView: View {
    @State private var callHistoryData: [CallHistoryData] = [CallHistoryData(date: "Yesterday", time: "9:35 PM")]
    var body: some View {
        NavigationStack {
            GeometryReader { geo in
                
                VStack(alignment: .leading, spacing: 20) {
                    
                    ForEach(callHistoryData) { calls in
                        NavigationLink(destination: {
                            
                        }, label: {
                            VStack(alignment: .leading, spacing: 20) {
                                HStack {
                                    Text("Call History")
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                }
                                Divider()
                                HStack(alignment: .top) {
                                    VStack(alignment: .leading,spacing: 5) {
                                        Text("Outgoing")
                                        
                                        Text("Call time")
                                            .font(.callout)
                                            .foregroundStyle(.gray)
                                    }
                                    Spacer()
                                    Text(calls.date)
                                    Text("•")
                                    Text(calls.time)
                                    
                                }
                            }
                            
                        })
                        .navigationLinkIndicatorVisibility(.hidden)
                        .padding()
                    }
                    Button(action: {
                        
                    }, label: {
                        
                            Text("Share Contact")
                            .padding()
                    })
                    .frame(width: geo.size.width, alignment: .leading)
                    .glassEffect(.clear)
                }
                .foregroundStyle(.white)
                
            }
        }
    }
    
}
#Preview {
    CallHistoryDetailsView()
}
