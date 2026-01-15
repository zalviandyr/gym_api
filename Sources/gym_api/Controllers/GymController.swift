import Fluent
import Vapor

struct GymController: RouteCollection {
    func boot(routes: any Vapor.RoutesBuilder) throws {
        let gyms = routes.grouped("gyms")

        gyms.get(use: index)
        gyms.post(use: create)

        gyms.get(":id", use: show)
        gyms.put(":id", use: update)
        gyms.delete(":id", use: delete)
    }

    @Sendable func index(req: Request) async throws -> [Gym] {
        try await Gym.query(on: req.db).all()
    }

    @Sendable func create(req: Request) async throws -> Gym {
        let gym = try req.content.decode(Gym.self)
        try await gym.save(on: req.db)

        return gym
    }

    @Sendable func show(req: Request) async throws -> Gym {
        guard let gym = try await Gym.find(req.parameters.get("id"), on: req.db) else {
            throw Abort(.notFound)
        }

        return gym
    }

    @Sendable func update(req: Request) async throws -> Gym {
        guard let gym = try await Gym.find(req.parameters.get("id"), on: req.db) else {
            throw Abort(.notFound)
        }

        let updatedGym = try req.content.decode(Gym.self)

        gym.name = updatedGym.name
        gym.coordinates.latitude = updatedGym.coordinates.latitude
        gym.coordinates.longitude = updatedGym.coordinates.longitude
        gym.city = updatedGym.city
        gym.country = updatedGym.country

        try await gym.save(on: req.db)
        return gym
    }

    @Sendable func delete(req: Request) async throws -> Gym {
        guard let gym = try await Gym.find(req.parameters.get("id"), on: req.db) else {
            throw Abort(.notFound)
        }

        try await gym.delete(on: req.db)
        return gym
    }
}
