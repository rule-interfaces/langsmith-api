public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1.Sso.EmailVerification {
    public struct Send: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Sso.EmailVerification {
    public var send: LangSmith.Path.V1.Sso.EmailVerification.Send { .init(contract: contract) }
}

extension LangSmith.Path.V1.Sso.EmailVerification.Send {
    public func callAsFunction(email: String, samlProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.sso.emailVerification.send(LangSmithContracts3.V1.Sso.EmailVerification.Send.RequestValues.CallAsFunction(email: email, samlProviderId: samlProviderId))
    }
}
