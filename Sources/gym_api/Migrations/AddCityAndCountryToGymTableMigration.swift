import Fluent

struct AddCityAndCountryToGymTableMigration: AsyncMigration {
    func revert(on database: any FluentKit.Database) async throws {
        try await database.schema("gyms")
            .deleteField("city")
            .deleteField("country")
            .update()
    }

    func prepare(on database: any FluentKit.Database) async throws {
        try await database.schema("gyms")
            .field("city", .string)
            .field("country", .string)
            .update()
    }
}
