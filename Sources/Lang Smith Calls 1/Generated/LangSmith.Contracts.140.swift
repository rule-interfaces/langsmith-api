public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Orgs {
    public struct TtlSettings: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs {
    public var ttlSettings: LangSmith.Path.V1.Orgs.TtlSettings { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.TtlSettings {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.TTLSettings] { try await self.contract.v1.orgs.ttlSettings.list() }

    public func replace(
        defaultTraceTier: LangSmithContracts1.V1.Orgs.TtlSettings.Request.Replace.DefaultTraceTier,
        tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        applyToAllProjects: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.TTLSettings {
        try await self.contract.v1.orgs.ttlSettings.replace(
            LangSmithContracts1.V1.Orgs.TtlSettings.Request.Replace(defaultTraceTier: defaultTraceTier, tenantId: tenantId, applyToAllProjects: applyToAllProjects)
        )
    }
}
