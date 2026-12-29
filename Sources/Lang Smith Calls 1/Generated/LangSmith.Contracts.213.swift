public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.Runs {
    public struct Group: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Runs {
    public var group: LangSmith.Path.V1.Runs.Group { .init(contract: contract) }
}

extension LangSmith.Path.V1.Runs.Group {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        filter: String? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil
    ) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.runs.group.create(
            LangSmithContracts2.V1.Runs.Group.Request.Create(sessionId: sessionId, filter: filter, startTime: startTime, endTime: endTime, offset: offset, limit: limit)
        )
    }
}
