//
//  MedicalGuideListViewModel.swift
//  Project
//
//  Created by Victor Catão on 07/01/19.
//  Copyright (c) 2019 Victor Catao. All rights reserved.
//

import UIKit
import MapKit

class MedicalGuideListViewModel {
    
    var list: [MedicalGuideModel] = []
    var qualifications: [QualificacaoLista]?
    
    func getMapItems() -> [MapItem] {
        var arr: [MapItem] = []
        for guide in list {
            if let lat = guide.lat?.replacingOccurrences(of: ",", with: ".").doubleValue, let long = guide.long?.replacingOccurrences(of: ",", with: ".").doubleValue {
                let coords = CLLocationCoordinate2D(latitude: lat, longitude: long)
                arr.append(MapItem(coordinates: coords, title: guide.title))
            }
        }
        return arr
    }

    func getQualifications() -> [QualificacaoLista]? {
        return self.qualifications ?? []
    }
    
}
