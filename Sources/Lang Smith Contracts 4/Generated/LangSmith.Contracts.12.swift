public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts4.V1.Platform.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Examples: Examples.Interface, Sendable {
        public protocol Interface {
            var delete: LangSmithContracts4.V1.Platform.Datasets.Examples.Delete { get }
            var metadata: LangSmithContracts4.V1.Platform.Datasets.Examples.Metadata { get }
            func create(
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Create
            ) async throws(LangSmith.Failure) -> LangSmith.ExamplesExamplesCreatedResponse
            func update(
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.ExamplesExamplesUpdatedResponse
            func deleteExampleId(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, exampleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "examples"
        HTTP.Body.multipart(LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "examples"
        HTTP.Body.multipart(LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.DeleteExampleId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "examples"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var exampleId: [String: HTTP.Body.Multipart.File]
        public var exampleIdInputs: [String: HTTP.Body.Multipart.File]
        public var exampleIdOutputs: [String: HTTP.Body.Multipart.File]
        public var exampleIdAttachmentsName: [String: HTTP.Body.Multipart.File]

        public init(
            exampleId: [String: HTTP.Body.Multipart.File],
            exampleIdInputs: [String: HTTP.Body.Multipart.File],
            exampleIdOutputs: [String: HTTP.Body.Multipart.File] = [:],
            exampleIdAttachmentsName: [String: HTTP.Body.Multipart.File] = [:]
        ) {
            self.exampleId = exampleId
            self.exampleIdInputs = exampleIdInputs
            self.exampleIdOutputs = exampleIdOutputs
            self.exampleIdAttachmentsName = exampleIdAttachmentsName
        }
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Request {
    public struct Update: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var exampleId: [String: HTTP.Body.Multipart.File]
        public var exampleIdInputs: [String: HTTP.Body.Multipart.File]
        public var exampleIdOutputs: [String: HTTP.Body.Multipart.File]
        public var exampleIdAttachmentsOperations: [String: HTTP.Body.Multipart.File]
        public var exampleIdAttachmentName: [String: HTTP.Body.Multipart.File]

        public init(
            exampleId: [String: HTTP.Body.Multipart.File],
            exampleIdInputs: [String: HTTP.Body.Multipart.File] = [:],
            exampleIdOutputs: [String: HTTP.Body.Multipart.File] = [:],
            exampleIdAttachmentsOperations: [String: HTTP.Body.Multipart.File] = [:],
            exampleIdAttachmentName: [String: HTTP.Body.Multipart.File] = [:]
        ) {
            self.exampleId = exampleId
            self.exampleIdInputs = exampleIdInputs
            self.exampleIdOutputs = exampleIdOutputs
            self.exampleIdAttachmentsOperations = exampleIdAttachmentsOperations
            self.exampleIdAttachmentName = exampleIdAttachmentName
        }
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        var exampleId: [String: HTTP.Body.Multipart.File] = [:]
        var exampleIdInputs: [String: HTTP.Body.Multipart.File] = [:]
        var exampleIdOutputs: [String: HTTP.Body.Multipart.File] = [:]
        var exampleIdAttachmentsName: [String: HTTP.Body.Multipart.File] = [:]
        for (partName, sent) in files {
            guard let sent = sent.first else { continue }
            if partName.contains(".attachments.") {
                exampleIdAttachmentsName[partName] = sent
            } else if partName.hasSuffix(".outputs") {
                exampleIdOutputs[partName] = sent
            } else if partName.hasSuffix(".inputs") {
                exampleIdInputs[partName] = sent
            } else if !partName.isEmpty {
                exampleId[partName] = sent
            }
        }
        guard !exampleId.isEmpty else { return nil }
        guard !exampleIdInputs.isEmpty else { return nil }
        self.init(exampleId: exampleId, exampleIdInputs: exampleIdInputs, exampleIdOutputs: exampleIdOutputs, exampleIdAttachmentsName: exampleIdAttachmentsName)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        for (partName, sent) in exampleId { parts[partName] = [sent] }
        for (partName, sent) in exampleIdInputs { parts[partName] = [sent] }
        for (partName, sent) in exampleIdOutputs { parts[partName] = [sent] }
        for (partName, sent) in exampleIdAttachmentsName { parts[partName] = [sent] }
        return parts
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Update {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        var exampleId: [String: HTTP.Body.Multipart.File] = [:]
        var exampleIdInputs: [String: HTTP.Body.Multipart.File] = [:]
        var exampleIdOutputs: [String: HTTP.Body.Multipart.File] = [:]
        var exampleIdAttachmentsOperations: [String: HTTP.Body.Multipart.File] = [:]
        var exampleIdAttachmentName: [String: HTTP.Body.Multipart.File] = [:]
        for (partName, sent) in files {
            guard let sent = sent.first else { continue }
            if partName.hasSuffix(".attachments_operations") {
                exampleIdAttachmentsOperations[partName] = sent
            } else if partName.contains(".attachment.") {
                exampleIdAttachmentName[partName] = sent
            } else if partName.hasSuffix(".outputs") {
                exampleIdOutputs[partName] = sent
            } else if partName.hasSuffix(".inputs") {
                exampleIdInputs[partName] = sent
            } else if !partName.isEmpty {
                exampleId[partName] = sent
            }
        }
        guard !exampleId.isEmpty else { return nil }
        self.init(
            exampleId: exampleId,
            exampleIdInputs: exampleIdInputs,
            exampleIdOutputs: exampleIdOutputs,
            exampleIdAttachmentsOperations: exampleIdAttachmentsOperations,
            exampleIdAttachmentName: exampleIdAttachmentName
        )
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        for (partName, sent) in exampleId { parts[partName] = [sent] }
        for (partName, sent) in exampleIdInputs { parts[partName] = [sent] }
        for (partName, sent) in exampleIdOutputs { parts[partName] = [sent] }
        for (partName, sent) in exampleIdAttachmentsOperations { parts[partName] = [sent] }
        for (partName, sent) in exampleIdAttachmentName { parts[partName] = [sent] }
        return parts
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.Examples.Request.Update {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
