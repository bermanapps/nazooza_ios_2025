//
//  AgentPayments.swift
//  Nazooza
//
//  Created by Reuven Berman on 22/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation

func currentAgentHasActiveSubscription(callback: @escaping ((Bool) )->Void) {
    checkWithAppleIfValidSubsciption() { validSubscription in
        print("2124: Callback for check subscription: Valid: \(validSubscription)")
        if(validSubscription) {
            print("2124: User has valid subscription")
            callback(true)
        } else {
            print("2124: User has no valid subscription")
            callback(false)
        }
    }
}
