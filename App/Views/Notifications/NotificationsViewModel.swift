//
//  NotificationsViewModel.swift
//  Project
//
//  Created by Policlin on 18/09/22.
//  Copyright © 2022 Policlin. All rights reserved.
//

import Foundation

class NotificationsViewModel {
    
    private var notifications: [NotificationApp] = []
    private var selectedNotificationsIndex: [Int] = []
    private(set) var didFetchData = false
    
    var numberOfRows: Int {
        return notifications.count
    }
    
    func fetchNotifications(success: @escaping ()->(), error: @escaping (String)->()) {
        MAPPManager.getNotifications { notifications in
            self.didFetchData = true
            self.notifications = notifications.lista ?? []
            success()
        } error: { err, _ in
            self.didFetchData = true
            error(err)
        }
    }
    
    func cleanSelectedNotifications() {
        selectedNotificationsIndex.removeAll()
    }
    
    func didTapSelectAll(isSelected: Bool) {
        selectedNotificationsIndex.removeAll()
        if isSelected {
            selectedNotificationsIndex = notifications.enumerated().map({$0.offset})
        }
    }
    
    func deleteSelectedNotifications(success: @escaping ()->(), error: @escaping (String)->()) {
        let ids: [String] = selectedNotificationsIndex
            .map({notifications[$0].id})
            .compactMap({$0})
        
        MAPPManager.deleteNotifications(ids: ids) {
            success()
        } error: { err, _ in
            error(err)
        }
    }
    
    func getNotification(at index: Int) -> NotificationApp {
        return notifications[index]
    }
    
    func isSelected(index: Int) -> Bool {
        return selectedNotificationsIndex.contains(index)
    }
    
    func select(index: Int) {
        if selectedNotificationsIndex.contains(index) {
            selectedNotificationsIndex.removeAll(where: {$0 == index})
        } else {
            selectedNotificationsIndex.append(index)
        }
    }
    
}
