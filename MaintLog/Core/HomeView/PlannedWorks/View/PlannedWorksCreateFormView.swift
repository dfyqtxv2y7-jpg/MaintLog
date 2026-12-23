//
//  PlannedWorksCreateFormView.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 22/12/2026.
//

import SwiftUI

struct plannedWorksCreateFormView: View {
    
    //--NAV STACK
    @Binding var path: NavigationPath
    
    
    //-- DM
    @State private var externalID = ""
    @State private var WPdescription = ""
    @State private var plannedStartDate: Date? = nil
    @State private var plannedEndDate: Date? = nil
    @State var actualStartDate: Date
    @State var actualEndtDate: Date? = nil
    @State private var status = ""
    @State private var hasWPReopened = false
    
    
    
    var body: some View {
        ScrollView{
            VStack(alignment: .leading){
                Text("Please enter information about Planned Works")
                    .foregroundStyle(Color.theme.textSecondary)
                    .font(Font.default)
                    .padding(.horizontal, 20)
                
                Divider()
                
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.theme.borderDefault)
                    .frame(
                        maxWidth: .infinity,
                        minHeight: 575
                    )
                    .overlay{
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
                            
                            actualStartDateField()
                        }
                        .padding()
                        .frame(
                            maxWidth: .infinity,
                            alignment: .leading)
                    }
                    .padding(20)
                
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.theme.borderDefault)
                    .frame(
                        maxWidth: .infinity,
                        minHeight: 300
                    )
                    .overlay{
                        VStack(alignment: .leading, spacing: 10){
                            
                            Text("End Date")
                                .font(Font.title3)
                                .fontWeight(.semibold)
                            
                            plannedEndDateField()
                            
                            ActualEndDateField()
                            
                        }
                        .padding()
                        .frame(
                            maxWidth: .infinity,
                            alignment: .leading)
                    }
                    .padding(20)
            }
            .frame(minWidth: 10, maxWidth: .infinity, alignment: .leading)
        }
        .navigationTitle(Text("Planned Works"))
    }
}

#Preview {
    NavigationStack{
        plannedWorksCreateFormView(
            path: .constant(NavigationPath()),
            actualStartDate: .now,
            actualEndtDate: .now)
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
                DatePicker("Select Date", selection: $actualStartDate)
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
    
