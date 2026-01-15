import Fluent
import FluentPostgresDriver
import Vapor

// configures your application
public func configure(_ app: Application) async throws {
    // uncomment to serve files from /Public folder
    // app.middleware.use(FileMiddleware(publicDirectory: app.directory.publicDirectory))

    // database configuration
    app.databases.use(
        .postgres(
            configuration: .init(
                hostname: Environment.get("POSTGRES_HOST") ?? "localhost",
                port: Environment.get("POSTGRES_PORT").flatMap(Int.init(_:))
                    ?? SQLPostgresConfiguration.ianaPortNumber,
                username: Environment.get("POSTGRES_USER") ?? "vapor",
                password: Environment.get("POSTGRES_PASSWORD") ?? "vapor",
                database: Environment.get("POSTGRES_DB") ?? "vapor",
                tls: .disable
            )
        ), as: .psql)

    // migrations
    app.migrations.add(CreateGymTableMigration())
    app.migrations.add(AddCityAndCountryToGymTableMigration())

    // register routes
    try routes(app)
}
