//
//  FlightDetailsView.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 01/01/2027.
//

import SwiftUI
import SwiftData


struct FlightDetailsView: View {
    
    //-- NAV STACK
//    @Binding var path: NavigationPath
    
    //--ENV
    @Environment(\.modelContext)
    private var modelContext

  //  @StateObject private var viewModel = MaintLogVM()
    
    @Bindable var log: MaintLogDataModel
    
    @State private var saveError: String?

    

    var body: some View {
        
        Text("A")
        //Text()
        
//        TextField(
//            "WAW",
//            text: $arrivalPreviousAirport
//        )
//        .autocorrectionDisabled(true)
//        .textInputAutocapitalization(.characters)
    }
}

//#Preview {
//   // FlightDetailsView()
//    NavigationStack {
//        FlightDetailsView(path: .constant(NavigationPath(log)))
//   }
//}


#Preview {
    let data = try! MaintLogPreviewData.make()

    NavigationStack {
        FlightDetailsView(log: data.log)
    }
    .modelContainer(data.container)
}
