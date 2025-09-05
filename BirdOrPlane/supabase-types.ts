export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export type Database = {
  public: {
    Tables: {
      achievements: {
        Row: {
          badge_color: string | null
          category: string
          created_at: string | null
          criteria: Json
          description: string
          icon_name: string | null
          id: string
          is_active: boolean | null
          is_secret: boolean | null
          name: string
          points: number | null
          sort_order: number | null
        }
        Insert: {
          badge_color?: string | null
          category: string
          created_at?: string | null
          criteria: Json
          description: string
          icon_name?: string | null
          id?: string
          is_active?: boolean | null
          is_secret?: boolean | null
          name: string
          points?: number | null
          sort_order?: number | null
        }
        Update: {
          badge_color?: string | null
          category?: string
          created_at?: string | null
          criteria?: Json
          description?: string
          icon_name?: string | null
          id?: string
          is_active?: boolean | null
          is_secret?: boolean | null
          name?: string
          points?: number | null
          sort_order?: number | null
        }
        Relationships: []
      }
      aircraft_types: {
        Row: {
          category: string | null
          created_at: string | null
          cruise_speed_kmh: number | null
          iata_code: string | null
          icao_code: string
          id: string
          image_url: string | null
          is_rare: boolean | null
          manufacturer: string
          max_range_km: number | null
          model: string
          typical_seats: number | null
        }
        Insert: {
          category?: string | null
          created_at?: string | null
          cruise_speed_kmh?: number | null
          iata_code?: string | null
          icao_code: string
          id?: string
          image_url?: string | null
          is_rare?: boolean | null
          manufacturer: string
          max_range_km?: number | null
          model: string
          typical_seats?: number | null
        }
        Update: {
          category?: string | null
          created_at?: string | null
          cruise_speed_kmh?: number | null
          iata_code?: string | null
          icao_code?: string
          id?: string
          image_url?: string | null
          is_rare?: boolean | null
          manufacturer?: string
          max_range_km?: number | null
          model?: string
          typical_seats?: number | null
        }
        Relationships: []
      }
      airlines: {
        Row: {
          country: string | null
          created_at: string | null
          iata_code: string | null
          icao_code: string | null
          id: string
          is_active: boolean | null
          logo_url: string | null
          name: string
        }
        Insert: {
          country?: string | null
          created_at?: string | null
          iata_code?: string | null
          icao_code?: string | null
          id?: string
          is_active?: boolean | null
          logo_url?: string | null
          name: string
        }
        Update: {
          country?: string | null
          created_at?: string | null
          iata_code?: string | null
          icao_code?: string | null
          id?: string
          is_active?: boolean | null
          logo_url?: string | null
          name?: string
        }
        Relationships: []
      }
      spots: {
        Row: {
          aircraft_type_id: string | null
          airline_id: string | null
          altitude_ft: number | null
          created_at: string | null
          destination_airport: string | null
          distance_km: number | null
          flight_number: string | null
          heading: number | null
          id: string
          latitude: number | null
          location_point: unknown | null
          longitude: number | null
          origin_airport: string | null
          registration: string | null
          speed_kmh: number | null
          spot_method: string | null
          spotted_at: string | null
          user_id: string
          user_latitude: number | null
          user_location_point: unknown | null
          user_longitude: number | null
        }
        Insert: {
          aircraft_type_id?: string | null
          airline_id?: string | null
          altitude_ft?: number | null
          created_at?: string | null
          destination_airport?: string | null
          distance_km?: number | null
          flight_number?: string | null
          heading?: number | null
          id?: string
          latitude?: number | null
          location_point?: unknown | null
          longitude?: number | null
          origin_airport?: string | null
          registration?: string | null
          speed_kmh?: number | null
          spot_method?: string | null
          spotted_at?: string | null
          user_id: string
          user_latitude?: number | null
          user_location_point?: unknown | null
          user_longitude?: number | null
        }
        Update: {
          aircraft_type_id?: string | null
          airline_id?: string | null
          altitude_ft?: number | null
          created_at?: string | null
          destination_airport?: string | null
          distance_km?: number | null
          flight_number?: string | null
          heading?: number | null
          id?: string
          latitude?: number | null
          location_point?: unknown | null
          longitude?: number | null
          origin_airport?: string | null
          registration?: string | null
          speed_kmh?: number | null
          spot_method?: string | null
          spotted_at?: string | null
          user_id?: string
          user_latitude?: number | null
          user_location_point?: unknown | null
          user_longitude?: number | null
        }
        Relationships: [
          {
            foreignKeyName: "spots_aircraft_type_id_fkey"
            columns: ["aircraft_type_id"]
            isOneToOne: false
            referencedRelation: "aircraft_types"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "spots_airline_id_fkey"
            columns: ["airline_id"]
            isOneToOne: false
            referencedRelation: "airlines"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "spots_user_id_fkey"
            columns: ["user_id"]
            isOneToOne: false
            referencedRelation: "users"
            referencedColumns: ["id"]
          },
        ]
      }
      user_achievements: {
        Row: {
          achievement_id: string
          id: string
          spot_id: string | null
          unlocked_at: string | null
          user_id: string
        }
        Insert: {
          achievement_id: string
          id?: string
          spot_id?: string | null
          unlocked_at?: string | null
          user_id: string
        }
        Update: {
          achievement_id?: string
          id?: string
          spot_id?: string | null
          unlocked_at?: string | null
          user_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "user_achievements_achievement_id_fkey"
            columns: ["achievement_id"]
            isOneToOne: false
            referencedRelation: "achievements"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "user_achievements_spot_id_fkey"
            columns: ["spot_id"]
            isOneToOne: false
            referencedRelation: "spots"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "user_achievements_user_id_fkey"
            columns: ["user_id"]
            isOneToOne: false
            referencedRelation: "users"
            referencedColumns: ["id"]
          },
        ]
      }
      users: {
        Row: {
          avatar_url: string | null
          created_at: string | null
          display_name: string | null
          email: string | null
          favorite_aircraft_type: string | null
          favorite_airline: string | null
          id: string
          onboarding_completed: boolean | null
          total_spots: number | null
          unique_aircraft_types: number | null
          unique_airlines: number | null
          updated_at: string | null
          username: string | null
        }
        Insert: {
          avatar_url?: string | null
          created_at?: string | null
          display_name?: string | null
          email?: string | null
          favorite_aircraft_type?: string | null
          favorite_airline?: string | null
          id: string
          onboarding_completed?: boolean | null
          total_spots?: number | null
          unique_aircraft_types?: number | null
          unique_airlines?: number | null
          updated_at?: string | null
          username?: string | null
        }
        Update: {
          avatar_url?: string | null
          created_at?: string | null
          display_name?: string | null
          email?: string | null
          favorite_aircraft_type?: string | null
          favorite_airline?: string | null
          id?: string
          onboarding_completed?: boolean | null
          total_spots?: number | null
          unique_aircraft_types?: number | null
          unique_airlines?: number | null
          updated_at?: string | null
          username?: string | null
        }
        Relationships: []
      }
    }
    Views: {}
    Functions: {}
    Enums: {}
  }
}