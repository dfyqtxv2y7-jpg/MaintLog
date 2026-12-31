//
//  PlannedWorkPhotos.swift
//  MaintLog
//
//  Created by Maciek Witanowski on 31/12/2026.
//

import Foundation
import SwiftData


@Model
final class PlannedWorkPhotos {
    @Attribute(.externalStorage)

    var data: Data

    var plannedWorks: PlannedWorkDataModel?

    init(data: Data){
        self.data = data
    }
}
