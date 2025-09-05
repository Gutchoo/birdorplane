import Foundation
// Comment out Supabase import until package is added
// import Supabase

class SupabaseClient {
    static let shared = SupabaseClient()
    
    let supabaseURL = URL(string: "https://alzscvskrkhuavbunvcv.supabase.co")!
    let supabaseAnonKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFsenNjdnNrcmtodWF2YnVudmN2Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTY2MTI3MjEsImV4cCI6MjA3MjE4ODcyMX0.OmWWfPrwn1soCP7TNE-3f_xcBb4JShJRgVfG1uqI7rc"
    
    // Temporarily commented out until Supabase package is added
    // let client: SupabaseClient
    
    private init() {
        // Will initialize Supabase client after package is added
        // self.client = SupabaseClient(url: supabaseURL, key: supabaseAnonKey)
    }
    
    // Temporarily commented out
    // var auth: GoTrueClient {
    //     return client.auth
    // }
    
    // var database: PostgrestClient {
    //     return client.database
    // }
    
    // var functions: FunctionsClient {
    //     return client.functions
    // }
    
    // var storage: SupabaseStorageClient {
    //     return client.storage
    // }
}