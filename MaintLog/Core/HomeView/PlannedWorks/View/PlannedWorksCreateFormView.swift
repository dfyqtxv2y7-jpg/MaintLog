//
//  PlannedWorksCreateFormView.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 22/12/2026.
//

import SwiftUI
import SwiftData

struct plannedWorksCreateFormView: View {
    
    //--NAV STACK
    @Binding var path: NavigationPath
    
    //==GLOBAL & VM
    @Environment(\.modelContext) private var modelContext

    @StateObject private var viewModel = PlannedWorksVM()
    
    
    //-- DM
    @State private var externalID = ""
    @State private var WPdescription = ""
    @State private var plannedStartDate: Date? = nil
    @State private var plannedEndDate: Date? = nil
    @State var actualStartDate: Date? = nil
    @State var actualEndtDate: Date? = nil
    @State private var status = ""
    @State private var hasWPReopened = false
    
    //-- LOGIC
    @State private var isReadyToClose = false
    @State private var isStarted = false
    
    
    
    var body: some View {
        ScrollView{
            VStack(alignment: .leading){
                Text("Please enter information about Planned Works")
                    .foregroundStyle(Color.theme.textSecondary)
                    .font(Font.default)
                    .padding(.horizontal, 20)
                
                Divider()

                        VStack(alignment: .leading, spacing: 10){
                            
                            Text("WP Information")
                                .font(Font.title3)
                                .fontWeight(.semibold)
                            
                            Divider()
                            
                            externalIDField()
                            
                            WPdescriptionField()
                            
                            Text("Start Time")
                                .font(Font.title3)
                                .fontWeight(.semibold)
                            
                            Divider()
                            
                            plannedStartDateField()
                            
                            //-- Q: is it started
                            
                            Toggle("Is it already started?", isOn: Binding(
                                get: { actualStartDate != nil },
                                set: { started in
                                    actualStartDate = started ? (actualStartDate ?? .now) : nil
                                    isStarted = started
                                    
                                    if !started{
                                        actualEndtDate = nil
                                        isReadyToClose = false
                                    }
                                    }
                                )
                            )

                            if actualStartDate != nil {
                                
                                actualStartDateField()
                                
                                //-- Q: is it end?
                                Toggle("Is it already closed?",
                                   // isOn: $isReadyToClose,
                                    isOn: Binding(
                                    get: { actualEndtDate != nil },
                                    set: { closed in
                                        actualEndtDate = closed ? (actualEndtDate ?? .now ) : nil
                                        isReadyToClose = closed
                                    }
                                )
                                )
                            }
                                
                                if actualEndtDate != nil {

                                    ActualEndDateField()
                            }
                        }
                        .padding()
                        .frame(
                            maxWidth: .infinity,
                            alignment: .leading)
                
                Button {
                    let savedWork = viewModel.saveWPForm(
                        in: modelContext,
                        externalID: externalID,
                        WPdescription: WPdescription,
                        plannedStartDate: plannedStartDate,
                        plannedEndDate: plannedEndDate,
                        actualStartDate: actualStartDate,
                        actualEndtDate: actualEndtDate,
                        hasWPReopened: hasWPReopened
                    )

                    if savedWork != nil && !path.isEmpty {
                        path.removeLast()
                    }
                } label: {
                    RoundedRectangle(cornerRadius: 25)
                        .frame(minWidth: 100, maxWidth: .infinity, minHeight: 75, maxHeight: 75)
                        .padding(.horizontal, 20)
                        .foregroundStyle(Color.theme.actionPrimary)
                        .overlay{
                            Spacer()
                            Text(isReadyToClose ? "CLOSE AND CERTIFY" : "SAVE")
                                .foregroundStyle(Color.theme.textInverse)
                            Spacer()
                    }
                }


                    }
            }
            .frame(minWidth: 10, maxWidth: .infinity, alignment: .leading)
        .navigationTitle(Text("Planned Works"))
    }
}

#Preview {
    NavigationStack{
        plannedWorksCreateFormView(
            path: .constant(NavigationPath()),
            actualStartDate: nil,
            actualEndtDate: nil)
    }
}


extension plannedWorksCreateFormView{
    
    private func externalIDField() -> some View{
        VStack(alignment: .leading) {
            Text("External ID *")
                .foregroundStyle(Color.theme.textPrimary)
                .font(Font.callout)
                .fontWeight(.semibold)
            
            HStack(spacing: 5){
                Image(systemName: "book.pages")
                Divider()
                    .frame(width: 15)
                TextField(
                    "eg. WP/L-21DEC2026",
                    text: $externalID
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
        .padding(10)
    }
    
    
    private func WPdescriptionField() -> some View{
        VStack(alignment: .leading) {
            Text("WP Description *")
                .foregroundStyle(Color.theme.textPrimary)
                .font(Font.callout)
                .fontWeight(.semibold)
            
            HStack(spacing: 5){
                Image(systemName: "book.pages.fill")
                Divider()
                    .frame(width: 15)
                TextField(
                    "eg.DY + A1",
                    text: $WPdescription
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
        .padding(10)
    }
    
    private func plannedStartDateField() -> some View{
        VStack(alignment: .leading) {
            Text("Planned Start Date")
                .foregroundStyle(Color.theme.textPrimary)
                .font(Font.callout)
                .fontWeight(.semibold)
            
            HStack(spacing: 5){
                Image(systemName: "calendar")
                    .scaleEffect(1.17)
                    .padding(.horizontal, 10)
                Divider()
                    .frame(width: 0)
                DatePicker("Select Date", selection: Binding(get:{ plannedStartDate ?? .now},
                                                             set: {
                    plannedStartDate = $0
                }
                    )
                )
                            .datePickerStyle(.wheel)
            }
            .scaleEffect(0.9)
            .padding(.horizontal)
            .frame(height: 75)
            .frame(minWidth: 325, maxWidth: .infinity)
            .background(Color.theme.fieldBackground)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay{
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.theme.borderDefault)
            }
        }
        .padding(10)
    }
    
    private func actualStartDateField() -> some View{
        VStack(alignment: .leading) {
            Text("Actual Start Date")
                .foregroundStyle(Color.theme.textPrimary)
                .font(Font.callout)
                .fontWeight(.semibold)
            
            HStack(spacing: 5){
                Image(systemName: "calendar")
                    .scaleEffect(1.17)
                    .padding(.horizontal, 10)
                Divider()
                    .frame(width: 0)
                DatePicker("", selection: Binding(get:{ actualStartDate ?? .now},
                set: {
                    plannedStartDate = $0
                }
                    )
                )
                .datePickerStyle(.wheel)
            }
            .scaleEffect(0.9)
            .padding(.horizontal)
            .frame(height: 75)
            .frame(minWidth: 325, maxWidth: .infinity)
            .background(Color.theme.fieldBackground)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay{
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.theme.borderDefault)
            }
        }
        .padding(10)
    }
    
    private func plannedEndDateField() -> some View{
        VStack(alignment: .leading) {
            Text("Planned Start Date")
                .foregroundStyle(Color.theme.textPrimary)
                .font(Font.callout)
                .fontWeight(.semibold)
            
            HStack(spacing: 5){
                Image(systemName: "calendar")
                    .scaleEffect(1.17)
                    .padding(.horizontal, 10)
                Divider()
                    .frame(width: 0)
                DatePicker("Select Date", selection: Binding(get:{ plannedEndDate ?? .now},
                                                             set: {
                    plannedEndDate = $0
                }
                                                            )
                )
                .datePickerStyle(.wheel)
            }
            .scaleEffect(0.9)
            .padding(.horizontal)
            .frame(height: 75)
            .frame(minWidth: 325, maxWidth: .infinity)
            .background(Color.theme.fieldBackground)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay{
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.theme.borderDefault)
            }
        }
        .padding(10)
    }
       
        
        private func ActualEndDateField() -> some View{
            VStack(alignment: .leading) {
                Text("Planned Start Date")
                    .foregroundStyle(Color.theme.textPrimary)
                    .font(Font.callout)
                    .fontWeight(.semibold)
                
                HStack(spacing: 5){
                    Image(systemName: "calendar")
                        .scaleEffect(1.17)
                        .padding(.horizontal, 10)
                    Divider()
                        .frame(width: 0)
                    DatePicker("Select Date", selection: Binding(get:{ actualEndtDate ?? .now},
                                                                 set: {
                        actualEndtDate = $0
                    }
                                                                )
                    )
                    .datePickerStyle(.wheel)
                }
                .scaleEffect(0.9)
                .padding(.horizontal)
                .frame(height: 75)
                .frame(minWidth: 325, maxWidth: .infinity)
                .background(Color.theme.fieldBackground)
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .overlay{
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.theme.borderDefault)
                }
            }
            .padding(10)
        }
    }


//
//
//private func aircraftInformationTable() -> some View{
//    RoundedRectangle(cornerRadius: 20)
//        .stroke(Color.theme.borderDefault)
//        .frame(
//            maxWidth: .infinity,
//            minHeight: 325
//        )
//        .overlay(alignment: .topLeading) {
//            VStack(alignment: .leading, spacing: 10) {
//                Text("Aircraft Information")
//                    .font(Font.title3)
//                    .fontWeight(.semibold)
//                
//                Divider()
//                
//                registrationForm()
//                
//                HStack{
//                aircraftTypeForm()
//                }
//                
//                clientForm()
//
//            }
//            .padding()
//            .frame(
//                maxWidth: .infinity,
//                alignment: .leading
//            )
//        }
//        .padding(.horizontal, 20)
    



//Button(role: .cancel){
//    if let createdLog = viewModel.saveMaintLogForm(
//        in: modelContext,
//        departurePreviousAirport: departurePreviousAirport,
//        departurePreviousTime: departurePreviousTime,
//        arrivalPreviousAirport: arrivalPreviousAirport,
//        arrivalPreviousTime: arrivalPreviousTime,
//        flightNumberPreviousFlight: flightNumberPreviousFlight,
//        departureScheduleAirport: departureScheduleAirport,
//        departureScheduleTime: departureScheduleTime,
//        arrivalScheduleAirport: arrivalScheduleAirport,
//        flightNumberScheduleFlight: flightNumberScheduleFlight,
//        aircraftRegistration: aircraftRegistration,
//        aircraftType: aircraftType,
//        aircraftSubType: aircraftSubType,
//        referenceNo: referenceNo,
//        station: station,
//   //     status: status,
//        customer: selectedCustomer
//    ) {
//        path.append(HomeRoute.maintLog(createdLog))
//    }
//} label: {
//    RoundedRectangle(cornerRadius: 25)
//        .frame(minWidth: 100, maxWidth: .infinity, minHeight: 50, maxHeight: 75)
//        .padding(.trailing, 20)
//        .foregroundStyle(Color.theme.actionPrimary)
//        .overlay{
//            Spacer()
//            Text("Create new MainLog")
//                .foregroundStyle(Color.theme.textInverse)
//            Spacer()
//    }
//}
