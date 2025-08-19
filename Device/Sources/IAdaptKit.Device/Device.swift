// The Swift Programming Language
// https://docs.swift.org/swift-book

import SUtilKit_SwiftUI
import Foundation

public final class Device{
    @MainActor
    public static var current: DeviceType {
        return getDeviceType()
    }
    
    @MainActor
    public static func getDeviceType() -> DeviceType {
        switch UtilKUIDevice.getUserInterfaceIdiom() {
        case .phone:
            return .iPhone
        case .pad:
            // iPad 尺寸判断
            let width = UtilKUIScreen.getRelativeWidth()
            
            // 12.9英寸 iPad Pro
            if width >= 1024 {
                return .iPad13Inch
            }
            
            // 11英寸 iPad Pro (第三代及以后)
            else if width >= 834 {
                return .iPad11Inch
            }
            
            // 其他 iPad
            else {
                return .iPad11Inch//"iPad (其他尺寸)"
            }
        default:
            return .iPhone//"未知设备"
        }
    }
}
