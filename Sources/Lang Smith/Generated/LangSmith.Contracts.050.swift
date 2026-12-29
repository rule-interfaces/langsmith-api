public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Platform {
    public struct View: Sendable {
        package let contract: LangSmithContracts.API
        package let viewId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Platform {
    public func view(_ viewId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Platform.View { .init(contract: contract, viewId: viewId) }
}

extension LangSmith.Path.V1.Platform.View {
    public func get() async throws(LangSmith.Failure) -> LangSmith.CustomviewsTracingView { try await self.contract.v1.platform.tracingViews.get(viewId: self.viewId) }

    public func update(compiled: String? = nil, name: String? = nil, runtimeVersion: Int64? = nil, source: String? = nil) async throws(LangSmith.Failure) -> LangSmith.CustomviewsTracingView {
        try await self.contract.v1.platform.tracingViews.update(
            viewId: self.viewId,
            LangSmithContracts4.V1.Platform.TracingViews.Request.Update(compiled: compiled, name: name, runtimeVersion: runtimeVersion, source: source)
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.tracingViews.delete(viewId: self.viewId) }
}
