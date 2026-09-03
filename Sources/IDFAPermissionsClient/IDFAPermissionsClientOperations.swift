import Combine
import Prelude
import Foundation

extension IDFAPermissionsClient {
  public enum Operations {}
}

extension IDFAPermissionsClient.Operations {
  public struct RequestAuthorizationStatus: SyncFunction {
    public typealias Input = Void
    public typealias Output = AnyPublisher<IDFAPermissionsClient.AuthorizationStatus, Never>
    
    public init(_ call: @escaping SyncSignature) {
      self.call = call
    }
    
    public let call: SyncSignature
    public func callAsFunction(_ input: Input) -> Output { call(input) }
  }
  
  public struct RequestAuthorization: SyncFunction {
    public typealias Input = Void
    public typealias Output = AnyPublisher<IDFAPermissionsClient.AuthorizationStatus, Never>
    
    public init(_ call: @escaping SyncSignature) {
      self.call = call
    }
    
    public let call: SyncSignature
    public func callAsFunction(_ input: Input) -> Output { call(input) }
  }
  
  public struct RequestIDFA: SyncFunction {
    public typealias Input = Void
    public typealias Output = AnyPublisher<UUID?, Never>
    
    public init(_ call: @escaping SyncSignature) {
      self.call = call
    }
    
    public let call: SyncSignature
    public func callAsFunction(_ input: Input) -> Output { call(input) }
  }
}
