@_spi(WinRTInternal) import WinAppSDK
@_spi(WinRTInternal) import WindowsFoundation

// The Window runtime class implements ICompositionSupportsSystemBackdrop without listing it in its metadata `requires`, so the
// projected Window class carries no conformance for it. C#/WinRT reaches the interface with window.As<ICompositionSupportsSystemBackdrop>();
// this is the same QueryInterface. MicaController / DesktopAcrylicController.AddSystemBackdropTarget take the interface.
extension Window {
    /// The window as ICompositionSupportsSystemBackdrop, or nil when it does not implement the interface.
    public func asCompositionSupportsSystemBackdrop() -> ICompositionSupportsSystemBackdrop? {
        guard let swiftAbi: __ABI_Microsoft_UI_Composition.ICompositionSupportsSystemBackdrop = try? thisPtr.QueryInterface() else {
            return nil
        }
        return __IMPL_Microsoft_UI_Composition.ICompositionSupportsSystemBackdropBridge.from(abi: RawPointer(swiftAbi))
    }
}
