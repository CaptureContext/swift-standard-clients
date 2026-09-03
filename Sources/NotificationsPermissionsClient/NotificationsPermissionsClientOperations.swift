import Combine
import Prelude

extension NotificationsPermissionsClient {
  public enum Operations {}
}

extension NotificationsPermissionsClient.Operations {
  public struct RequestAuthorizationStatus: SyncFunction {
    public typealias Input = Void
    public typealias Output = AnyPublisher<NotificationsPermissionsClient.AuthorizationStatus, Never>
    
    public init(_ call: @escaping SyncSignature) {
      self.call = call
    }
    
    public let call: SyncSignature
    public func callAsFunction(_ input: Input) -> Output { call(input) }
  }
  
  public struct RequestAuthorization: SyncFunction {
    public typealias Input = NotificationsPermissionsClient.AuthorizationOptions
    public typealias Output = AnyPublisher<NotificationsPermissionsClient.AuthorizationStatus, Never>
    
    public init(_ call: @escaping SyncSignature) {
      self.call = call
    }
    
    public let call: SyncSignature
    public func callAsFunction(_ input: Input) -> Output { call(input) }
    
    public func callAsFunction(options: Input) -> Output {
      return call(options)
    }
  }
  
  public struct ConfigureRemoteNotifications: SyncFunction {
    public enum Input { case register, unregister }
    public typealias Output = Void
    
    public init(_ call: @escaping SyncSignature) {
      self.call = call
    }
    
    public let call: SyncSignature
    public func callAsFunction(_ input: Input) { call(input) }
  }
}
