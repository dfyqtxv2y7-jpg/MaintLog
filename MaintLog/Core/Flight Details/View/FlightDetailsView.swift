//
//  FlightDetailsView.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 01/01/2027.
//

import SwiftUI
import SwiftData


struct FlightDetailsView: View {
    
    @Binding var path: NavigationPath

    var body: some View {
        Text("FLIGHT DETAILS VIEW")
    }
}

#Preview {
   // FlightDetailsView()
    NavigationStack {
       PlannedWorksView(path: .constant(NavigationPath()))
   }
}
