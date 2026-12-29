public import Coder
public import Email
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1 {
    public struct Orgs: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var orgs: LangSmith.Path.V1.Orgs { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs {
    public func list(
        skipCreate: Bool? = nil,
        includeTier: Bool? = nil,
        includeAll: Bool? = nil,
        includeNeedingSignIn: Bool? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.OrganizationListItem] {
        try await self.contract.v1.orgs.list(
            LangSmithContracts1.V1.Orgs.Request.ListQuery(skipCreate: skipCreate, includeTier: includeTier, includeAll: includeAll, includeNeedingSignIn: includeNeedingSignIn)
        )
    }

    public func create(displayName: String, isPersonal: Bool, securityContact: Coder::Coder.Text<Email::Email.Address>? = nil) async throws(LangSmith.Failure) -> LangSmith.OrganizationPGSchemaSlim {
        try await self.contract.v1.orgs.create(LangSmithContracts1.V1.Orgs.Request.Create(displayName: displayName, isPersonal: isPersonal, securityContact: securityContact))
    }
}
