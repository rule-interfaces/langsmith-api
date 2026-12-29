public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts2.V1.Datasets.Upload.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> LangSmith.Dataset
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Upload: HTTP.Interface {}

extension LangSmithContracts2.V1.Datasets.Upload.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/datasets/upload"
        HTTP.Body.multipart(LangSmithContracts2.V1.Datasets.Upload.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Upload {
    public enum RequestValues {}
}

extension LangSmithContracts2.V1.Datasets.Upload.RequestValues {
    public struct CallAsFunction: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var inputKeys: [String]
        public var name: String?
        public var dataType: LangSmithContracts2.V1.Datasets.Upload.RequestValues.CallAsFunction.Values.DataType?
        public var outputKeys: [String]?
        public var metadataKeys: [String]?
        public var description: String?
        public var inputsSchemaDefinition: String?
        public var outputsSchemaDefinition: String?
        public var transformations: String?
        public var inputKeyMappings: String?
        public var outputKeyMappings: String?
        public var metadataKeyMappings: String?
        public var tagValueIds: String?

        public init(
            file: HTTP.Body.Multipart.File,
            inputKeys: [String],
            name: String? = nil,
            dataType: LangSmithContracts2.V1.Datasets.Upload.RequestValues.CallAsFunction.Values.DataType? = nil,
            outputKeys: [String]? = nil,
            metadataKeys: [String]? = nil,
            description: String? = nil,
            inputsSchemaDefinition: String? = nil,
            outputsSchemaDefinition: String? = nil,
            transformations: String? = nil,
            inputKeyMappings: String? = nil,
            outputKeyMappings: String? = nil,
            metadataKeyMappings: String? = nil,
            tagValueIds: String? = nil
        ) {
            self.file = file
            self.inputKeys = inputKeys
            self.name = name
            self.dataType = dataType
            self.outputKeys = outputKeys
            self.metadataKeys = metadataKeys
            self.description = description
            self.inputsSchemaDefinition = inputsSchemaDefinition
            self.outputsSchemaDefinition = outputsSchemaDefinition
            self.transformations = transformations
            self.inputKeyMappings = inputKeyMappings
            self.outputKeyMappings = outputKeyMappings
            self.metadataKeyMappings = metadataKeyMappings
            self.tagValueIds = tagValueIds
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Upload.RequestValues.CallAsFunction.Values.DataType {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Datasets.Upload.RequestValues.CallAsFunction.Values {
    public enum DataType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case kv
        case llm
        case chat
    }
}

extension LangSmithContracts2.V1.Datasets.Upload.RequestValues.CallAsFunction {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(
            file: file,
            inputKeys: values.inputKeys,
            name: values.name,
            dataType: values.dataType,
            outputKeys: values.outputKeys,
            metadataKeys: values.metadataKeys,
            description: values.description,
            inputsSchemaDefinition: values.inputsSchemaDefinition,
            outputsSchemaDefinition: values.outputsSchemaDefinition,
            transformations: values.transformations,
            inputKeyMappings: values.inputKeyMappings,
            outputKeyMappings: values.outputKeyMappings,
            metadataKeyMappings: values.metadataKeyMappings,
            tagValueIds: values.tagValueIds
        )
    }

    public var values: Values {
        .init(
            inputKeys: inputKeys,
            name: name,
            dataType: dataType,
            outputKeys: outputKeys,
            metadataKeys: metadataKeys,
            description: description,
            inputsSchemaDefinition: inputsSchemaDefinition,
            outputsSchemaDefinition: outputsSchemaDefinition,
            transformations: transformations,
            inputKeyMappings: inputKeyMappings,
            outputKeyMappings: outputKeyMappings,
            metadataKeyMappings: metadataKeyMappings,
            tagValueIds: tagValueIds
        )
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension LangSmithContracts2.V1.Datasets.Upload.RequestValues.CallAsFunction {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var inputKeys: [String]
        public var name: String?
        public var dataType: LangSmithContracts2.V1.Datasets.Upload.RequestValues.CallAsFunction.Values.DataType?
        public var outputKeys: [String]?
        public var metadataKeys: [String]?
        public var description: String?
        public var inputsSchemaDefinition: String?
        public var outputsSchemaDefinition: String?
        public var transformations: String?
        public var inputKeyMappings: String?
        public var outputKeyMappings: String?
        public var metadataKeyMappings: String?
        public var tagValueIds: String?

        public init(
            inputKeys: [String],
            name: String? = nil,
            dataType: LangSmithContracts2.V1.Datasets.Upload.RequestValues.CallAsFunction.Values.DataType? = nil,
            outputKeys: [String]? = nil,
            metadataKeys: [String]? = nil,
            description: String? = nil,
            inputsSchemaDefinition: String? = nil,
            outputsSchemaDefinition: String? = nil,
            transformations: String? = nil,
            inputKeyMappings: String? = nil,
            outputKeyMappings: String? = nil,
            metadataKeyMappings: String? = nil,
            tagValueIds: String? = nil
        ) {
            self.inputKeys = inputKeys
            self.name = name
            self.dataType = dataType
            self.outputKeys = outputKeys
            self.metadataKeys = metadataKeys
            self.description = description
            self.inputsSchemaDefinition = inputsSchemaDefinition
            self.outputsSchemaDefinition = outputsSchemaDefinition
            self.transformations = transformations
            self.inputKeyMappings = inputKeyMappings
            self.outputKeyMappings = outputKeyMappings
            self.metadataKeyMappings = metadataKeyMappings
            self.tagValueIds = tagValueIds
        }
    }
}
