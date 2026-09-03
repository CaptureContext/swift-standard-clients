import Foundation
import Prelude

extension CacheClient {
  public enum Operations {}
}

extension CacheClient.Operations {
  public struct Save<CacheKey: Hashable, CachedValue>: SyncFunction {
    public typealias Input = (CacheKey, CachedValue, Int?)
    public typealias Output = Void
    
    public init(_ call: @escaping SyncSignature) {
      self.call = call
    }
    
    public var call: SyncSignature
    public func callAsFunction(_ input: Input) { call(input) }
    public func callAsFunction(
      _ value: CachedValue,
      withCost cost: Int? = nil,
      forKey key: CacheKey
    ) {
      call((key, value, cost))
    }
  }
  
  public struct Load<CacheKey: Hashable, CachedValue>: SyncFunction {
    public typealias Input = CacheKey
    public typealias Output = CachedValue?
    
    public init(_ call: @escaping SyncSignature) {
      self.call = call
    }
    
    public var call: SyncSignature
    public func callAsFunction(_ input: Input) -> Output { call(input) }
    public func callAsFunction(forKey key: CacheKey) -> CachedValue? {
      return call(key)
    }
  }
  
  public struct Remove<CacheKey: Hashable, CachedValue>: SyncFunction {
    public typealias Input = CacheKey
    public typealias Output = Void
    
    public init(_ call: @escaping SyncSignature) {
      self.call = call
    }
    
    public var call: SyncSignature
    public func callAsFunction(_ input: Input) { call(input) }
    public func callAsFunction(forKey key: CacheKey) {
      return call(key)
    }
  }
  
  public struct RemoveAllValues<CacheKey: Hashable, CachedValue>: SyncFunction {
    public typealias Input = Void
    public typealias Output = Void
    
    public init(_ call: @escaping SyncSignature) {
      self.call = call
    }
    
    public var call: SyncSignature
    public func callAsFunction(_ input: Input) { call(input) }
  }
}
