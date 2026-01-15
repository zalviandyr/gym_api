import Fluent

struct CreateGymTableMigration: AsyncMigration {
    func revert(on database: any FluentKit.Database) async throws {
        try await database.schema("gyms").delete()
    }

    func prepare(on database: any FluentKit.Database) async throws {
        try await database.schema("gyms")
            .id()
            .field("name", .string, .required)
            .field("coordinates_latitude", .float, .required)
            .field("coordinates_longitude", .float, .required)
            .unique(on: "name")
            .create()
    }
}
