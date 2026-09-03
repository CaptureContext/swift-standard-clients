import DataRepresentable
import Foundation
import Prelude

extension UserDefaultsClient {
  public enum Operations {}
}

extension UserDefaultsClient.Operations {
  public struct Save: SyncFunction {
    public typealias Input = (UserDefaultsClient.Key, Data)
    public typealias Output = Void
    
    public init(_ call: @escaping SyncSignature) {
      self.call = call
    }

    public var call: SyncSignature
    public func callAsFunction(_ input: Input) { call(input) }
    
    public func callAsFunction(
      _ value: DataRepresentable,
      forKey key: UserDefaultsClient.Key
    ) { return call((key, value.dataRepresentation)) }
  }

  public struct Load: SyncFunction {
    public typealias Input = UserDefaultsClient.Key
    public typealias Output = Data?
    
    public init(_ call: @escaping SyncSignature) {
      self.call = call
    }
    
    public var call: SyncSignature
    public func callAsFunction(_ input: Input) -> Output { call(input) }
    
    public func callAsFunction<Value: DataRepresentable>(
      of type: Value.Type = Value.self,
      forKey key: UserDefaultsClient.Key
    ) -> Value? {
      return call(key).flatMap(Value.init(dataRepresentation:))
    }
  }

  public struct Remove: SyncFunction {
    public typealias Input = UserDefaultsClient.Key
    public typealias Output = Void
    
    public init(_ call: @escaping SyncSignature) {
      self.call = call
    }

    public var call: SyncSignature
    public func callAsFunction(_ input: Input) { call(input) }
    
    public func callAsFunction(forKey key: UserDefaultsClient.Key) {
      return call(key)
    }
  }
}
