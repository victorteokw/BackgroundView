import AppKit

@IBDesignable public class BackgroundView: NSView {
    
    @IBInspectable public var backgroundColor: NSColor? {
        didSet {
            needsDisplay = true
        }
    }
    
    public override var wantsUpdateLayer: Bool {
        true
    }
    
    public override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        afterInit()
    }
    
    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        if let backgroundColor = coder.decodeObject(of: NSColor.self, forKey: "backgroundColor") {
            self.backgroundColor = backgroundColor
        }
        afterInit()
    }

    private func afterInit() {
        wantsLayer = true
    }
    
    public override func encode(with coder: NSCoder) {
        super.encode(with: coder)
        coder.encode(backgroundColor, forKey: "backgroundColor")
    }
    
    public override func updateLayer() {
        super.updateLayer()
        layer?.backgroundColor = backgroundColor?.cgColor
    }
}
