//
//  PlannedWorkDetailView.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 22/12/2026.
//

import SwiftUI
import PhotosUI
import UIKit

struct PlannedWorkDetailView: View {
    
    let work: PlannedWorkDataModel
    
    
    //--PHOTO
    @State private var photoData: Data?
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var showPhotoSourceDialog = false
    @State private var showPhotoLibraryPicker = false
    @State private var showCamera = false
    @State private var photoErrorMessage: String?
    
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
                    showPhotoSourceDialog = true
                } label: {
                    RoundedRectangle(cornerRadius: 12)
                        .frame(minWidth: 100, maxWidth: .infinity, minHeight: 50, maxHeight: 50)
                        .padding(.horizontal, 20)
                        .foregroundStyle(Color.theme.actionSecondary)
                        .overlay{
                            Spacer()
                            HStack{
                                Image(systemName: "camera.shutter.button.fill")
                                    .foregroundStyle(Color.theme.textPrimary)
                                    
                                Text("ADD PHOTO")
                                    .foregroundStyle(Color.theme.textPrimary)
                            }
                            Spacer()
                        }
                }
                
                if let photoData, let image = UIImage(data: photoData){
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .frame(maxHeight: 220)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .padding(.horizontal, 20)
                    
                    Button("REMOVE BUTTON"){
                        self.photoData = nil
                        self.selectedPhoto = nil
                    }
                    .padding(.horizontal, 20)
                }
                
                Button{
                } label: {
                    RoundedRectangle(cornerRadius: 12)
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
        .navigationTitle("Planned Works Details")
        .confirmationDialog("ADD PHOTO",
                            isPresented:  $showPhotoSourceDialog,
                            titleVisibility: .visible) {
            Button("Take a Photo"){
                guard UIImagePickerController.isSourceTypeAvailable(.camera)
                        else{
                    photoErrorMessage = "CAMERA IS NOT AVAILABLE"
                    return
                }
                showCamera = true
            }
            Button("Choose from Library"){
                showPhotoLibraryPicker = true
            }
            Button("Cancel", role: .cancel) {}
        }
        
            .photosPicker(
                isPresented: $showPhotoLibraryPicker,
                selection: $selectedPhoto,
                matching: .images)
            .onChange(of: selectedPhoto){
                _, newItem in
                guard let newItem else {return}
                
                Task{
                    do{
                        photoData = try await newItem.loadTransferable(type: Data.self)
                    } catch{
                        photoErrorMessage = "NOT ABLE TO SELECT PHOTO"
                    }
                }
            }
            .sheet(isPresented: $showCamera){
                CameraImagePicker { image in
                    if let image {
                        photoData = image.jpegData(compressionQuality: 0.85)
                    }
                    showCamera = false
                }
                    .ignoresSafeArea()
            }
            .alert("Photo Error",
            isPresented: Binding(
                get: {photoErrorMessage != nil},
                set: {isPresented in
                    if !isPresented{
                        photoErrorMessage = nil
                    }
                }
            )
            ) {
                Button("OK", role: .cancel){
                    photoErrorMessage = nil
                }
            } message: {
                Text(photoErrorMessage ?? "")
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
