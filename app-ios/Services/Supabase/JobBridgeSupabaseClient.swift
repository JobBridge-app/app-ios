//
//  JobBridgeSupabaseClient.swift
//  app-ios
//
//  Created by Codex on 26.06.26.
//

import Foundation
import Supabase

enum JobBridgeSupabaseClient {
    nonisolated static let shared = SupabaseClient(
        supabaseURL: URL(string: "https://fqaditikccbxivpxukxp.supabase.co")!,
        supabaseKey: "sb_publishable_PZ_NEBtb7fHdRyXvUt3tdQ_3x6tsJqP"
    )
}
