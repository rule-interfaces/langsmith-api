public import JSON
import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Orgs.Members {
    public struct Basic: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Members {
    public var basic: LangSmith.Path.V1.Orgs.Members.Basic { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Members.Basic {
    public func update(password: String? = nil, fullName: String? = nil) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.orgs.members.basic.update(LangSmithContracts1.V1.Orgs.Members.Basic.Request.Update(password: password, fullName: fullName))
    }
}
