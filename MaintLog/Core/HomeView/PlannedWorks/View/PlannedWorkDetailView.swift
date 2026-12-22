//
//  PlannedWorkDetailView.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 22/12/2026.
//

import SwiftUI

struct PlannedWorkDetailView: View {
    
    let work: PlannedWorkDataModel
    
    
    var body: some View {
        Text(work.externalID)
    }
}

//#Preview {
//    PlannedWorkDetailView(work: PlannedWorkDataModel)
//}


#Preview {
    let work = PlannedWorkDataModel(
        id: UUID(),
        externalID: "WP-001",
        WPdescription: "Inspection of landing gear",
        plannedStartDate: .now,
        plannedEndDate: .now.addingTimeInterval(86_400),
        actualStartDate: .now,
        actualEndtDate: .now,
        status: "Planned",
        hasWPReopened: false,
        maintLogs: []
    )

    NavigationStack {
        PlannedWorkDetailView(work: work)
    }
}
