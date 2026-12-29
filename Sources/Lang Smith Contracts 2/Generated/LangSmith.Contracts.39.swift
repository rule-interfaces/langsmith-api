public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import Lang_Smith_Types

extension LangSmithContracts2.V1.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Multipart: Multipart.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangSmithContracts2.V1.Runs.Multipart.Request.Create) async throws(LangSmith.Failure) -> [String: String]
        }
    }
}

extension LangSmithContracts2.V1.Runs.Multipart: HTTP.Interface {}

extension LangSmithContracts2.V1.Runs.Multipart.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/runs/multipart"
        HTTP.Body.multipart(LangSmithContracts2.V1.Runs.Multipart.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.Runs.Multipart {
    public enum Request {}
}

extension LangSmithContracts2.V1.Runs.Multipart.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var postRunId: [String: HTTP.Body.Multipart.File]
        public var patchRunId: [String: HTTP.Body.Multipart.File]
        public var postRunIdInputs: [String: HTTP.Body.Multipart.File]
        public var patchRunIdOutputs: [String: HTTP.Body.Multipart.File]
        public var feedbackRunId: [String: HTTP.Body.Multipart.File]
        public var attachmentRunIdFilename: [String: HTTP.Body.Multipart.File]

        public init(
            postRunId: [String: HTTP.Body.Multipart.File] = [:],
            patchRunId: [String: HTTP.Body.Multipart.File] = [:],
            postRunIdInputs: [String: HTTP.Body.Multipart.File] = [:],
            patchRunIdOutputs: [String: HTTP.Body.Multipart.File] = [:],
            feedbackRunId: [String: HTTP.Body.Multipart.File] = [:],
            attachmentRunIdFilename: [String: HTTP.Body.Multipart.File] = [:]
        ) {
            self.postRunId = postRunId
            self.patchRunId = patchRunId
            self.postRunIdInputs = postRunIdInputs
            self.patchRunIdOutputs = patchRunIdOutputs
            self.feedbackRunId = feedbackRunId
            self.attachmentRunIdFilename = attachmentRunIdFilename
        }
    }
}

extension LangSmithContracts2.V1.Runs.Multipart.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        var postRunId: [String: HTTP.Body.Multipart.File] = [:]
        var patchRunId: [String: HTTP.Body.Multipart.File] = [:]
        var postRunIdInputs: [String: HTTP.Body.Multipart.File] = [:]
        var patchRunIdOutputs: [String: HTTP.Body.Multipart.File] = [:]
        var feedbackRunId: [String: HTTP.Body.Multipart.File] = [:]
        var attachmentRunIdFilename: [String: HTTP.Body.Multipart.File] = [:]
        for (partName, sent) in files {
            guard let sent = sent.first else { continue }
            if partName.hasPrefix("patch.") && partName.hasSuffix(".outputs") {
                patchRunIdOutputs[partName] = sent
            } else if partName.hasPrefix("post.") && partName.hasSuffix(".inputs") {
                postRunIdInputs[partName] = sent
            } else if partName.hasPrefix("attachment.") {
                attachmentRunIdFilename[partName] = sent
            } else if partName.hasPrefix("feedback.") {
                feedbackRunId[partName] = sent
            } else if partName.hasPrefix("patch.") {
                patchRunId[partName] = sent
            } else if partName.hasPrefix("post.") {
                postRunId[partName] = sent
            }
        }
        self.init(
            postRunId: postRunId,
            patchRunId: patchRunId,
            postRunIdInputs: postRunIdInputs,
            patchRunIdOutputs: patchRunIdOutputs,
            feedbackRunId: feedbackRunId,
            attachmentRunIdFilename: attachmentRunIdFilename
        )
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        for (partName, sent) in postRunId { parts[partName] = [sent] }
        for (partName, sent) in patchRunId { parts[partName] = [sent] }
        for (partName, sent) in postRunIdInputs { parts[partName] = [sent] }
        for (partName, sent) in patchRunIdOutputs { parts[partName] = [sent] }
        for (partName, sent) in feedbackRunId { parts[partName] = [sent] }
        for (partName, sent) in attachmentRunIdFilename { parts[partName] = [sent] }
        return parts
    }
}

extension LangSmithContracts2.V1.Runs.Multipart.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
