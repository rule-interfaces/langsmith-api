import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Lang_Smith_Types

extension LangSmithContracts.API.AwsMarketplace {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Register: Register.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: LangSmithContracts.API.AwsMarketplace.Register.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension LangSmithContracts.API.AwsMarketplace.Register: HTTP.Interface {}

extension LangSmithContracts.API.AwsMarketplace.Register.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "aws-marketplace/register"
        HTTP.Body.multipart(LangSmithContracts.API.AwsMarketplace.Register.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, LangSmith.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing(), redirects: true), or: LangSmith.Failure.refusal)
    }
}

extension LangSmithContracts.API.AwsMarketplace.Register {
    public enum RequestValues {}
}

extension LangSmithContracts.API.AwsMarketplace.Register.RequestValues {
    public struct CallAsFunction: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var xAmznMarketplaceToken: String

        public init(xAmznMarketplaceToken: String) {
            self.xAmznMarketplaceToken = xAmznMarketplaceToken
        }
    }
}

extension LangSmithContracts.API.AwsMarketplace.Register.RequestValues.CallAsFunction {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(xAmznMarketplaceToken: values.xAmznMarketplaceToken)
    }

    public var values: Values { .init(xAmznMarketplaceToken: xAmznMarketplaceToken) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension LangSmithContracts.API.AwsMarketplace.Register.RequestValues.CallAsFunction {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-marketplace-token")
        public var xAmznMarketplaceToken: String

        public init(xAmznMarketplaceToken: String) {
            self.xAmznMarketplaceToken = xAmznMarketplaceToken
        }
    }
}
