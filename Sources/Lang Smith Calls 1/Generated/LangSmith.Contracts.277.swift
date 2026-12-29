public import JSON
import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1.Sso.EmailVerification {
    public struct Confirm: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Sso.EmailVerification {
    public var confirm: LangSmith.Path.V1.Sso.EmailVerification.Confirm { .init(contract: contract) }
}

extension LangSmith.Path.V1.Sso.EmailVerification.Confirm {
    public func callAsFunction(token: String) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.sso.emailVerification.confirm(LangSmithContracts3.V1.Sso.EmailVerification.Confirm.RequestValues.CallAsFunction(token: token))
    }
}
