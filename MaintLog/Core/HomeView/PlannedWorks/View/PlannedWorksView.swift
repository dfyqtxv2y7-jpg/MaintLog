//
//  PlannedWorksView.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 22/12/2026.
//

import SwiftUI

struct PlannedWorksView: View {
    
    @Binding var path: NavigationPath
    
    var body: some View {
        ScrollView {
            
            Text("AAaaaaaaaaaaaaa")
            Text("AAaaaaaaaaaaaaa")
            Text("AAaaaaaaaaaaaaa")
            Text("AAaaaaaaaaaaaaa")
            Text("AAaaaaaaaaaaaaa")
            Text("AAaaaaaaaaaaaaa")
            
         //   Spacer()
            
          
//            .onTapGesture {
//                print("[FUNC] CREATE WP RECORD")
//            }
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
                Text("Mint Work Log")
                    .font(.headline)
            }
        }
    }
//        .onAppear(
//            print("[VIEW] PlannedWorksView")
//        )
        
}
    
//    #Preview {
//        NavigationStack{
//            PlannedWorksView(path: $path)
//        }
//    }

#Preview {
    NavigationStack {
        PlannedWorksView(path: .constant(NavigationPath()))
    }
}
