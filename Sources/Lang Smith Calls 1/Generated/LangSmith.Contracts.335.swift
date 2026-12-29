public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform {
    public struct Issues: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var issues: LangSmith.Path.V1.Platform.Issues { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.Issues {
    public func list(
        sessionId: String? = nil,
        sessionName: String? = nil,
        status: LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.Status? = nil,
        severity: Int64? = nil,
        severityExact: [Int64]? = nil,
        activity: [LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.Activity]? = nil,
        tag: String? = nil,
        traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        updatedAt: String? = nil,
        sortBy: LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.SortBy? = nil,
        statusFirst: Bool? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.IssuesIssue] {
        try await self.contract.v1.platform.issues.list(
            LangSmithContracts4.V1.Platform.Issues.Request.ListQuery(
                sessionId: sessionId,
                sessionName: sessionName,
                status: status,
                severity: severity,
                severityExact: severityExact,
                activity: activity,
                tag: tag,
                traceId: traceId,
                updatedAt: updatedAt,
                sortBy: sortBy,
                statusFirst: statusFirst,
                limit: limit,
                offset: offset
            )
        ).body
    }

    public func listReply(
        sessionId: String? = nil,
        sessionName: String? = nil,
        status: LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.Status? = nil,
        severity: Int64? = nil,
        severityExact: [Int64]? = nil,
        activity: [LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.Activity]? = nil,
        tag: String? = nil,
        traceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        updatedAt: String? = nil,
        sortBy: LangSmithContracts4.V1.Platform.Issues.Request.ListQuery.SortBy? = nil,
        statusFirst: Bool? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts4.V1.Platform.Issues.Reply.ListHeaders, [LangSmith.IssuesIssue]> {
        try await self.contract.v1.platform.issues.list(
            LangSmithContracts4.V1.Platform.Issues.Request.ListQuery(
                sessionId: sessionId,
                sessionName: sessionName,
                status: status,
                severity: severity,
                severityExact: severityExact,
                activity: activity,
                tag: tag,
                traceId: traceId,
                updatedAt: updatedAt,
                sortBy: sortBy,
                statusFirst: statusFirst,
                limit: limit,
                offset: offset
            )
        )
    }
}
