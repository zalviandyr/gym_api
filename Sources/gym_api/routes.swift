import Vapor
import VaporProxy

func routes(_ app: Application) throws {
    app.get("**") { req async throws in
        try await req.fileio.asyncStreamFile(at: app.directory.publicDirectory + "index.html")
    }

    app.middleware.use(
        Proxy(
            passPathsUnder: "/mockpass",
            to: URL(string: "https://mockpass.demos.sg")!,
            configuration: .init(log: true)
        )
    )

    try app.grouped("api").register(collection: GymController())
}
