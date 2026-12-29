import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON
public import Lang_Smith_Types_1

extension LangSmith.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension LangSmith.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = LangSmith.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> LangSmith.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: LangSmith.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try LangSmith.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.identifier, reason: explanation?.reason)
    }

    public func serialize(_ output: LangSmith.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try LangSmith.Failure.Explanation.coder.serialize(
                .init(detail: reason.map { .string($0) }, code: code.map { .string($0) }),
                into: &text
            )
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension LangSmith.Failure.Refusal: Swift.Equatable {}
extension LangSmith.Failure.Refusal: Swift.Hashable {}
