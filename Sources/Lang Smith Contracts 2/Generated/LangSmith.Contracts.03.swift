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
public import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts2.V1.Examples {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts2.V1.Examples.Upload.Request.Create) async throws(LangSmith.Failure) -> [LangSmith.Example]
        }
    }
}

extension LangSmithContracts2.V1.Examples.Upload: HTTP.Interface {}

extension LangSmithContracts2.V1.Examples.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/examples/upload"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.multipart(LangSmithContracts2.V1.Examples.Upload.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.Examples.Upload {
    public enum Request {}
}

extension LangSmithContracts2.V1.Examples.Upload.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var inputKeys: [String]
        public var outputKeys: [String]?
        public var metadataKeys: [String]?

        public init(file: HTTP.Body.Multipart.File, inputKeys: [String], outputKeys: [String]? = nil, metadataKeys: [String]? = nil) {
            self.file = file
            self.inputKeys = inputKeys
            self.outputKeys = outputKeys
            self.metadataKeys = metadataKeys
        }
    }
}

extension LangSmithContracts2.V1.Examples.Upload.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, inputKeys: values.inputKeys, outputKeys: values.outputKeys, metadataKeys: values.metadataKeys)
    }

    public var values: Values { .init(inputKeys: inputKeys, outputKeys: outputKeys, metadataKeys: metadataKeys) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension LangSmithContracts2.V1.Examples.Upload.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var inputKeys: [String]
        public var outputKeys: [String]?
        public var metadataKeys: [String]?

        public init(inputKeys: [String], outputKeys: [String]? = nil, metadataKeys: [String]? = nil) {
            self.inputKeys = inputKeys
            self.outputKeys = outputKeys
            self.metadataKeys = metadataKeys
        }
    }
}
