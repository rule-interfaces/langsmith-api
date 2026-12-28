import LangSmith_Contracts_1
public import LangSmith_Types
public import LangSmith_Types_2

extension LangSmith.Path.V1 {
    public struct Info: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var info: LangSmith.Path.V1.Info { .init(contract: contract) }
}

extension LangSmith.Path.V1.Info {
    public func get() async throws(LangSmith.Failure) -> LangSmith.InfoInfoGetResponse { try await self.contract.v1.info.get() }
}
