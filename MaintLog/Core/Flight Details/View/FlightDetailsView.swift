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
        
        ZStack{
            Color.theme.surfaceSecondary
                .ignoresSafeArea()
            
            ScrollView{
         
                arrivalTab()
                
                departureTab()
                
            }
        }
    }
}


#Preview {
    let data = try! MaintLogPreviewData.make()

    NavigationStack {
        FlightDetailsView(log: data.log)
    }
    .modelContainer(data.container)
}


extension FlightDetailsView{
    
    private func arrivalTab() -> some View{
        
        VStack(alignment: .leading){
            
            
            Text("Please enter additional flight information")
                .foregroundStyle(Color.theme.textSecondary)
                .font(Font.default)
            
            Divider()
            
            
            Text("Arrival information")
                .font(Font.title3)
                .fontWeight(.semibold)
            
            Divider()
            
            acRegistrationTab()
                .padding(.bottom)
            
            acTypeTab()
                .padding(.bottom)
            
            HStack{
                InboundFlightTab()
                
                acStationTab()
            }
            .padding(.bottom)
            
            InboundFlightNoTab()
                .padding(.bottom)
            
            Divider()
            
            
        }
        .padding(.horizontal, 20)
        .navigationTitle("Flight Details")
    }
    
    private func acRegistrationTab() -> some View{
        
        VStack(alignment: .leading) {
            Text("Aircraft Registration: ")
                .foregroundStyle(Color.theme.textPrimary)
                .font(Font.callout)
                .fontWeight(.semibold)
            
            HStack(spacing: 5){
                Image(systemName: "book.pages")
                Divider()
                    .frame(width: 15)
                TextField(
                    "SP-LRA",
                    text: $log.aircraftRegistration
                )
                .autocorrectionDisabled(true)
                .textInputAutocapitalization(.characters)
            }
            .padding(.horizontal)
            .frame(height: 45)
            .background(Color.theme.fieldBackground)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay{
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.theme.borderDefault)
            }
        }
    }
    
    private func acStationTab() -> some View{
        
        VStack(alignment: .leading) {
            Text("Station")
                .foregroundStyle(Color.theme.textPrimary)
                .font(Font.callout)
                .fontWeight(.semibold)
            
            HStack(spacing: 5){
                Image(systemName: "book.pages")
                Divider()
                    .frame(width: 15)
                TextField(
                    "WAW",
                    text: $log.arrivalPreviousAirport
                )
                .autocorrectionDisabled(true)
                .textInputAutocapitalization(.characters)
            }
            .padding(.horizontal)
            .frame(height: 45)
            .background(Color.theme.fieldBackground)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay{
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.theme.borderDefault)
            }
        }
    }
    
    private func acTypeTab() -> some View{
        
        VStack(alignment: .leading) {
            Text("Aircraft Type")
                .foregroundStyle(Color.theme.textPrimary)
                .font(Font.callout)
                .fontWeight(.semibold)
            
            HStack(spacing: 5){
                Image(systemName: "book.pages")
                Divider()
                    .frame(width: 15)
                TextField(
                    "WAW",
                    text: $log.aircraftType
                )
                .autocorrectionDisabled(true)
                .textInputAutocapitalization(.characters)
            }
            .padding(.horizontal)
            .frame(height: 45)
            .background(Color.theme.fieldBackground)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay{
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.theme.borderDefault)
            }
        }
    }
    
    private func InboundFlightTab() -> some View{
        
        VStack(alignment: .leading) {
            Text("Inbound Flight")
                .foregroundStyle(Color.theme.textPrimary)
                .font(Font.callout)
                .fontWeight(.semibold)
            
            HStack(spacing: 5){
                Image(systemName: "book.pages")
                Divider()
                    .frame(width: 15)
                TextField(
                    "JFK",
                    text: $log.departurePreviousAirport
                )
                .autocorrectionDisabled(true)
                .textInputAutocapitalization(.characters)
            }
            .padding(.horizontal)
            .frame(height: 45)
            .background(Color.theme.fieldBackground)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay{
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.theme.borderDefault)
            }
        }
    }
    
    private func InboundFlightNoTab() -> some View{
        
        VStack(alignment: .leading) {
            Text("Inbound Flight No")
                .foregroundStyle(Color.theme.textPrimary)
                .font(Font.callout)
                .fontWeight(.semibold)
            
            HStack(spacing: 5){
                Image(systemName: "book.pages")
                Divider()
                    .frame(width: 15)
                TextField(
                    "LO27",
                    text: $log.flightNumberPreviousFlight
                )
                .autocorrectionDisabled(true)
                .textInputAutocapitalization(.characters)
            }
            .padding(.horizontal)
            .frame(height: 45)
            .background(Color.theme.fieldBackground)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay{
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.theme.borderDefault)
            }
        }
    }
    
    private func departureTab() -> some View{
        
        VStack(alignment: .leading){
            Text("Departure information")
                .font(Font.title3)
                .fontWeight(.semibold)
                .padding(.top)
            
            Divider()
        }
        .padding(.horizontal, 20)
    }
}
