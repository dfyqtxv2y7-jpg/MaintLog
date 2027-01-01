//
//  HomeTabView.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 29/08/2026.
//

import SwiftUI
import SwiftData

enum HomeRoute: Hashable {
    case createMaintLog
    case maintLog(MaintLogDataModel)
    case plannedWorks
    case plannedWorksCreateFormView
    case plannedWorkDetail(PlannedWorkDataModel)
    case flightDetailsView(MaintLogDataModel)
}

struct HomeTabView: View {
    @State private var homePath = NavigationPath()

    var body: some View {
        TabView{
            Tab("HOME", systemImage: "house"){
                NavigationStack(path: $homePath) {
                    HomeView()
                        .navigationDestination(for: HomeRoute.self) { route in
                            switch route {
                            case .createMaintLog:
                                MaintLogForm(path: $homePath)
                            case .maintLog(let log):
                                MaintLogView(
                                    path: $homePath,
                                    log: log
                                )
                            case .plannedWorks:
                                PlannedWorksView(path: $homePath)
                            case .plannedWorksCreateFormView:
                                plannedWorksCreateFormView(
                                    path: $homePath,
                                    actualStartDate: nil,
                                    actualEndtDate: nil
                                )
                            case .plannedWorkDetail(let work):
                                PlannedWorkDetailView(work: work)
                            case .flightDetailsView(let log): FlightDetailsView( log: log)
                            }
                        }
                }
            }
            Tab("Inventory", systemImage: "shippingbox.fill"){
                NavigationStack(){
                    InventoryView()
                }
            }
            Tab("Customer", systemImage: "person.spatialaudio.stereo.fill"){
                NavigationStack(){
                    CustomerView()
                }
            }
        }
        .tint(Color.theme.actionPressed)
        .onAppear{
            print("[VIEW] HomeTabView Appear")
        }
    }
}

#Preview {
    HomeTabView()
        .modelContainer(for: [MaintLogDataModel.self, CustomerDataModel.self,
                              OilUpliftDataModel.self, OilUpliftEntriesDataModel.self],
                        inMemory: true)
}

