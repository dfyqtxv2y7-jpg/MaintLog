//
//  PlannedWorksView.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 22/12/2026.
//

import SwiftUI
import SwiftData

struct PlannedWorksView: View {
    
    //-- STACK
    @Binding var path: NavigationPath
    
    //--WP FORM
    @Query(
        sort: \PlannedWorkDataModel.externalID)
    
    private var wp: [PlannedWorkDataModel]
    
    private var activeWP: [PlannedWorkDataModel] {
        wp.filter{
            $0.isDeleted != true
        }
    }
    
    
    //-- SWIPE ACTION
    @Environment(\.modelContext) private var modelContext
    
    @State private var WPToDelete: PlannedWorkDataModel?
    @State private var showDeleteAlert = false
    
    
    var body: some View {
        List{
            if wp.isEmpty{
                Text("NO WP FOR THIS LAYOVER")
                    
            } else {
                ForEach(wp) {
                    wp in
                    NavigationLink(value: HomeRoute.plannedWorkDetail(wp)) {
                        
                        
                        VStack(alignment: .leading) {
                            HStack{
                                Text(wp.externalID)
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundStyle(Color.theme.textPrimary)
                                
                                
                                Spacer()
                                
                                Text(wp.status)
                                    .foregroundStyle(PlannedWorksStatusModel(rawValue: wp.status)?.statusWPBadge ?? .gray)
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .fixedSize(horizontal: true, vertical: false)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 4)
                                    .overlay{
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(PlannedWorksStatusModel(rawValue:wp.status)?.statusWPBadge ?? .gray)
                                            .frame(minWidth: 20, maxWidth: 100, minHeight: 20, maxHeight: 25)
                                    }
                            }
                            
                            Text(wp.WPdescription)
                        }
                        .font(.callout)
                        .foregroundStyle(Color.theme.textSecondary)
                    }
                    .swipeActions{
                        Button("", systemImage: "minus.circle", role: .destructive) {
                            WPToDelete = wp
                            showDeleteAlert = true
                        }
                }
                }
            }
        }
        .scrollContentBackground(.hidden)
        .background(Color.theme.fieldBackground)
        .alert("DELET WO?", isPresented: $showDeleteAlert){
            Button("Cancel", role: .cancel) {
                WPToDelete = nil
            }
            Button("Delete", role: .destructive){
                guard let WPToDelete else {return}
                
                WPToDelete.isDeleted = true
                
                do{
                    try modelContext.save()
                } catch {
                    modelContext.rollback()
                    print("DIDNT DELETED")
                    }
                self.WPToDelete = nil
            }
        } message: {
            Text("Are you sure to delete this record?")
        }
        
        Button{
            path.append(HomeRoute.plannedWorksCreateFormView)
        } label: {
            RoundedRectangle(cornerRadius: 10)
                .frame(minWidth: 100, maxWidth: .infinity, minHeight: 75, maxHeight: 75)
                .padding(.horizontal, 20)
                .foregroundStyle(Color.theme.actionPrimary)
                .overlay{
                    //  Spacer()
                    Text("CREATE WP RECORD")
                        .foregroundStyle(Color.theme.textInverse)
                    //  Spacer()
                }
        }
        .onTapGesture {
            print("[FUNC] CREATE WP RECORD")
        }
        .toolbar{
            ToolbarItem(placement: .principal) {
                Text("Planned Work Package")
                    .font(.headline)
            }
        }
    }
}

#Preview {
    let container = try! ModelContainer(
        for:
            MaintLogDataModel.self,
            CustomerDataModel.self,
            OilUpliftDataModel.self,
            OilUpliftEntriesDataModel.self,
            PlannedWorkDataModel.self,
        configurations: ModelConfiguration(isStoredInMemoryOnly: true)
    )

    let context = container.mainContext

    context.insert(
        PlannedWorkDataModel(
            id: UUID(),
            externalID: "WP-10001",
            WPdescription: "Inspection of landing gear",
            plannedStartDate: .now,
            actualStartDate: nil,
            status: PlannedWorksStatusModel.notStarted.rawValue,
            hasWPReopened: false,
            maintLogs: [],
            createdAt: .now
        )
    )

    context.insert(
        PlannedWorkDataModel(
            id: UUID(),
            externalID: "WP-10002",
            WPdescription: "Replace cabin light",
            plannedStartDate: .now,
            actualStartDate: .now,
            status: PlannedWorksStatusModel.inProgress.rawValue,
            hasWPReopened: false,
            maintLogs: [],
            createdAt: .now
        )
    )

    return NavigationStack {
        PlannedWorksView(path: .constant(NavigationPath()))
    }
    .modelContainer(container)
}

