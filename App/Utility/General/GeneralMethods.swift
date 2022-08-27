//
//  GeneralMethods.swift
//  Catao
//
//  Created by Victor Catão on 30/12/18.
//  Copyright © 2018 Catao. All rights reserved.
//

import Foundation

func isUserLogged() -> Bool {
    return UserDefaults.standard.string(forKey: KEY_USER_TOKEN) != nil
}

func formatCurrency(value: Any?, moeda: String) -> String {
    if let nsNumber = value as! NSNumber? {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.maximumFractionDigits = 2
        formatter.locale = Locale(identifier: "pt_BR")
        formatter.currencySymbol = moeda
        let result = formatter.string(from: nsNumber)
        return (result != nil ? result! : "R$ 0,00")
    }
    
    return ""
}

