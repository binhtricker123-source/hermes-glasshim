// AntigravityShim.swift — iOS 26 SwiftUI symbols that Google Antigravity 1.1 (built with iOS 26 SDK) binds.
// Compiled into module ShimUIX (-> byte-patched to 7SwiftUI by patch_module_name.py), same as GlassShim.swift.
// Everything is a no-op / plausible-default implementation: layout survives, iOS-26 decoration absent.
import SwiftUI
import CoreGraphics

// MARK: SpacerSizing
public struct SpacerSizing: Equatable {
    public init() {}
    public static let fixed = SpacerSizing()
    public static let flexible = SpacerSizing()
}

// MARK: Toolbar / search behaviour types
public struct ToolbarItemVisibilityPriority: Equatable {
    public init() {}
    public static let high = ToolbarItemVisibilityPriority()
}

public struct ToolbarItemAxisBehavior: Equatable {
    public init() {}
    public static let horizontalOnly = ToolbarItemAxisBehavior()
    public static let verticalPreferred = ToolbarItemAxisBehavior()
}

public struct SearchToolbarBehavior: Equatable {
    public init() {}
    public static let automatic = SearchToolbarBehavior()
    public static let minimize = SearchToolbarBehavior()
}

// MARK: DefaultButtonLabel (iOS 26: Button("…") {} is Button<DefaultButtonLabel>)
public struct DefaultButtonLabel: View {
    public init() {}
    public var body: some View { EmptyView() }
}

// MARK: DefaultToolbarItem
public struct DefaultToolbarItem: ToolbarContent {
    public init(kind: ToolbarDefaultItemKind, placement: ToolbarItemPlacement) {}
    public var body: some ToolbarContent { ToolbarItem(placement: .automatic) { EmptyView() } }
}

// MARK: TupleContent (variadic generics)
public struct TupleContent<each Content: View>: View {
    public init(_ content: repeat each Content) {}
    public var body: some View { EmptyView() }
}

// MARK: Task modifiers
public struct _TaskModifier2: ViewModifier {
    public init(name: String, executorPreference: (any TaskExecutor)?, priority: TaskPriority?,
                action: @escaping @Sendable () async -> Void) {}
    public func body(content: Content) -> some View { content }
}

public struct _TaskValueModifier2<Value: Equatable>: ViewModifier {
    public init(id: Value, name: String, executorPreference: (any TaskExecutor)?, priority: TaskPriority?,
                action: @escaping @Sendable () async -> Void) {}
    public func body(content: Content) -> some View { content }
}

// MARK: Tag trait writer
public struct _TagTraitWritingModifier<Tag: Hashable>: ViewModifier {
    public init(tag: Tag) {}
    public func body(content: Content) -> some View { content }
}

// MARK: ButtonRole.close
extension ButtonRole {
    public static var close: ButtonRole { .cancel }
}

// MARK: EnvironmentValues
extension EnvironmentValues {
    public var toolbarVerticalEdge: HorizontalEdge? {
        get { nil }
        set {}
    }
}

// MARK: ToolbarContent / CustomizableToolbarContent options
extension ToolbarContent {
    public var axisBehavior: ToolbarItemAxisBehavior { .horizontalOnly }
    public var visibilityPriority: ToolbarItemVisibilityPriority { .high }
    public var sharedBackgroundVisibility: Visibility { .automatic }
}

extension CustomizableToolbarContent {
    public var axisBehavior: ToolbarItemAxisBehavior { .horizontalOnly }
    public var visibilityPriority: ToolbarItemVisibilityPriority { .high }
}

// MARK: View modifiers (exact symbols via @_silgen_name, same trick as GlassShim.swift)
extension View {
    @_silgen_name("$s7SwiftUI4ViewPAAE11safeAreaBar4edge9alignment7spacing7contentQrAA12VerticalEdgeO_AA19HorizontalAlignmentV12CoreGraphics7CGFloatVSgqd__yXEtAaBRd__lF")
    public func _shimSafeAreaBar<V: View>(_ edge: VerticalEdge,
                                          alignment: HorizontalAlignment = .center,
                                          spacing: CGFloat? = nil,
                                          @ViewBuilder content: () -> V) -> some View {
        self.safeAreaInset(edge: Self._edge(edge), spacing: spacing) { content() }
    }

    @_silgen_name("$s7SwiftUI4ViewPAAE21searchToolbarBehavioryQrAA06SearcheF0VF")
    public func _shimSearchToolbarBehavior(_ behavior: SearchToolbarBehavior) -> some View {
        self
    }

    private static func _edge(_ e: VerticalEdge) -> SwiftUI.Edge.Set {
        switch e {
        case .top: return .top
        default: return .bottom
        }
    }
}

// MARK: Button(role:action:) where Label == DefaultButtonLabel  (iOS 26)
extension Button where Label == DefaultButtonLabel {
    public init(role: ButtonRole?, action: @escaping () -> Void) {
        self.init(role: role, action: action) { DefaultButtonLabel() }
    }
}

// MARK: Section.create(isExpanded:content:header:footer:)
extension Section {
    public static func create<Content: View, Header: View, Footer: View>(
        isExpanded: Binding<Bool>?,
        @ViewBuilder content: () -> Content,
        @ViewBuilder header: () -> Header,
        @ViewBuilder footer: () -> Footer
    ) -> some View {
        content()
    }
}
