public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Sso.EmailVerification {
    public struct Status: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Sso.EmailVerification {
    public var status: LangSmith.Path.V1.Sso.EmailVerification.Status { .init(contract: contract) }
}

extension LangSmith.Path.V1.Sso.EmailVerification.Status {
    public func callAsFunction(email: String, samlProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.SSOEmailVerificationStatusResponse {
        try await self.contract.v1.sso.emailVerification.status(LangSmithContracts3.V1.Sso.EmailVerification.Status.RequestValues.CallAsFunction(email: email, samlProviderId: samlProviderId))
    }
}
