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
                VStack(alignment: .leading){
                    
                    
                    Text("Please enter additional flight information")
                        .foregroundStyle(Color.theme.textSecondary)
                        .font(Font.default)
                    
                    Divider()
                    
                    
                    Text("Arrival information")
                        .font(Font.title3)
                        .fontWeight(.semibold)
                    
                    Divider()
                    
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
                    
                    VStack(alignment: .leading) {
                        Text("Stattion")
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
                    
                    Divider()
                    
                    
                }
                .padding(.horizontal, 20)
                .navigationTitle("Flight Detail")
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
