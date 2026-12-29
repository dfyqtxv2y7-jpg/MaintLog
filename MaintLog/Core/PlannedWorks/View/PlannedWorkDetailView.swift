//
//  PlannedWorkDetailView.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 22/12/2026.
//

import SwiftUI

struct PlannedWorkDetailView: View {
    
    let work: PlannedWorkDataModel
    
    //--NAV STACK
  //  @Binding var path: NavigationPath
    
    var body: some View {
        ZStack{
            Color.theme.surfaceSecondary
                .ignoresSafeArea()
            VStack{
                
                VStack(alignment: .leading){
                    
                    HStack{
                        Text(work.externalID)
                            .font(.title)
                            .fontWeight(.bold)
                            .padding(.horizontal)
                        
                        Spacer()
                        
                        Text("\(work.status)")
                            .foregroundStyle(PlannedWorksStatusModel(rawValue: work.status)?.statusWPBadge ?? .gray)
                            .font(.caption)
                            .fontWeight(.semibold)
                            .fixedSize(horizontal: true, vertical: false)
                            .padding(.horizontal)
                        //    .padding(.vertical, 4)
                            .overlay{
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(PlannedWorksStatusModel(rawValue:work.status)?.statusWPBadge ?? .gray)
                                    .frame(minWidth: 20, maxWidth: 80, minHeight: 20, maxHeight: 25)
                            }
                            .padding()
                    }
                    
                    Divider()
                    
                    HStack{
                        Text("Description: ")
                            .foregroundStyle(Color.theme.textPrimary)
                            .font(.caption)
                            .fontWeight(.bold)
                            .lineLimit(2)
                            .multilineTextAlignment(.leading)
                            .fixedSize(
                                horizontal: false,
                                vertical: true
                            )
                        
                        Text(work.WPdescription)
                            .foregroundStyle(Color.theme.textSecondary)
                            .font(.caption)
                            .fontWeight(.semibold)
                            .lineLimit(2)
                            .multilineTextAlignment(.leading)
                            .fixedSize(
                                horizontal: false,
                                vertical: true
                            )
                    }
                    .padding(.horizontal)
                    
                    Divider()
                    
                    HStack{
                        VStack{
                            Text("Planned Start Date:")
                                .foregroundStyle(Color.theme.textPrimary)
                                .font(.caption)
                                .fontWeight(.bold)
                            if let date = work.plannedStartDate{
                                Text(date, format: .dateTime)
                                    .foregroundStyle(Color.theme.textSecondary)
                                    .font(.caption)
                                    .fontWeight(.semibold)
                            } else {
                                Text("N/A")
                                    .foregroundStyle(Color.theme.textSecondary)
                                    .font(.caption)
                                    .fontWeight(.semibold)
                            }
                            
                            Divider()
                            
                            Text("Actual Start Date:")
                                .foregroundStyle(Color.theme.textPrimary)
                                .font(.caption)
                                .fontWeight(.bold)
                            if let date = work.actualStartDate{
                                Text(date, format: .dateTime)
                                    .foregroundStyle(Color.theme.textSecondary)
                                    .font(.caption)
                                    .fontWeight(.semibold)
                            } else {
                                Text("N/A")
                                    .foregroundStyle(Color.theme.textSecondary)
                                    .font(.caption)
                                    .fontWeight(.semibold)
                            }
                            
                        }
                        .frame(maxHeight: 100)
                        
                        
                        VStack{
                            Text("Planned End Date:")
                                .foregroundStyle(Color.theme.textPrimary)
                                .font(.caption)
                                .fontWeight(.bold)
                            if let date = work.plannedStartDate{
                                Text(date, format: .dateTime)
                                    .foregroundStyle(Color.theme.textSecondary)
                                    .font(.caption)
                                    .fontWeight(.semibold)
                            } else {
                                Text("N/A")
                                    .foregroundStyle(Color.theme.textSecondary)
                                    .font(.caption)
                                    .fontWeight(.semibold)
                            }
                            
                            Divider()
                            
                            Text("Actual End Date:")
                                .foregroundStyle(Color.theme.textPrimary)
                                .font(.caption)
                                .fontWeight(.bold)
                            if let date = work.actualEndtDate{
                                Text(date, format: .dateTime)
                                    .foregroundStyle(Color.theme.textSecondary)
                                    .font(.caption)
                                    .fontWeight(.semibold)
                            } else {
                                Text("N/A")
                                    .foregroundStyle(Color.theme.textSecondary)
                                    .font(.caption)
                                    .fontWeight(.semibold)
                            }
                            
                        }
                    }
                    .frame(maxHeight: 100)
                    
                }
                .padding(.horizontal)
                .padding(.vertical)
                .frame(minWidth: 80)
                .background{
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.theme.borderStrong)
                        .padding(.horizontal)
                }
                
                Spacer()
                
                Button{
                } label: {
                    RoundedRectangle(cornerRadius: 20)
                        .frame(minWidth: 100, maxWidth: .infinity, minHeight: 75, maxHeight: 75)
                        .padding(.horizontal, 20)
                        .foregroundStyle(Color.theme.actionPrimary)
                        .overlay{
                            Spacer()
                            Text("A")
                                .foregroundStyle(Color.theme.textInverse)
                            Spacer()
                                           }
                }
            }
            

        }
    }
}


#Preview {
    let work = PlannedWorkDataModel(
        id: UUID(),
        externalID: "WP-001",
        WPdescription: "Inspection of landing gear",
        plannedStartDate: .now,
        plannedEndDate: .now.addingTimeInterval(86_400),
        actualStartDate: .now,
        actualEndtDate: .now,
        status: "CNL",
        hasWPReopened: false,
        maintLogs: []
    )
    
    NavigationStack {
        NavigationStack{
            PlannedWorkDetailView(work: work)
            
        }
    }
}
