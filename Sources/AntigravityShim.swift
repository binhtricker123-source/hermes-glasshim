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
    public init() {}
    public func body(content: Content) -> some View { content }
}

public struct _TaskValueModifier2<Value: Equatable>: ViewModifier {
    public init() {}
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

// MARK: ToolbarContent / CustomizableToolbarContent modifiers (iOS 26: funcs, not properties)
extension ToolbarContent {
    public func axisBehavior(_ behavior: ToolbarItemAxisBehavior) -> some ToolbarContent { self }
    public func visibilityPriority(_ priority: ToolbarItemVisibilityPriority) -> some ToolbarContent { self }
    public func sharedBackgroundVisibility(_ visibility: Visibility) -> some ToolbarContent { self }
}

extension CustomizableToolbarContent {
    public func axisBehavior(_ behavior: ToolbarItemAxisBehavior) -> some CustomizableToolbarContent { self }
    public func visibilityPriority(_ priority: ToolbarItemVisibilityPriority) -> some CustomizableToolbarContent { self }
}

// MARK: View modifiers (exact symbols via @_silgen_name, same trick as GlassShim.swift)
extension View {
    @_silgen_name("$s7SwiftUI4ViewPAAE11safeAreaBar4edge9alignment7spacing7contentQrAA12VerticalEdgeO_AA19HorizontalAlignmentV12CoreGraphics7CGFloatVSgqd__yXEtAaBRd__lF")
    public func _shimSafeAreaBar<V: View>(_ edge: VerticalEdge,
                                          alignment: HorizontalAlignment = .center,
                                          spacing: CGFloat? = nil,
                                          @ViewBuilder content: () -> V) -> some View {
        self.safeAreaInset(edge: edge, alignment: alignment, spacing: spacing) { content() }
    }

    @_silgen_name("$s7SwiftUI4ViewPAAE21searchToolbarBehavioryQrAA06SearcheF0VF")
    public func _shimSearchToolbarBehavior(_ behavior: SearchToolbarBehavior) -> some View {
        self
    }
}

// MARK: Button(role:action:) where Label == DefaultButtonLabel  (iOS 26)
@_silgen_name("$s7SwiftUI6ButtonVA2A07DefaultC5LabelVRszrlE4role6actionACyAEGAA0C4RoleV_yyctcfC")
public func _shimButtonRoleAction(role: ButtonRole?, action: @escaping () -> Void) -> Button<DefaultButtonLabel> {
    Button(role: role, action: action) { DefaultButtonLabel() }
}

// MARK: Section.create(isExpanded:content:header:footer:)
@_silgen_name("$s7SwiftUI7SectionV6create10isExpanded7content6header6footerACyxq_q0_GAA7BindingVySbGSg_q_xq0_tFZ")
public func _shimSectionCreate<Parent: View, Content: View, Footer: View>(
    isExpanded: Binding<Bool>?,
    @ViewBuilder content: () -> Content,
    @ViewBuilder header: () -> Parent,
    @ViewBuilder footer: () -> Footer
) -> Section<Parent, Content, Footer> {
    Section(content: content, header: header, footer: footer)
}

// MARK: ForEach.create for Identifiable (iOS 26)
@_silgen_name("$s7SwiftUI7ForEachVAA7Element_2IDQZRs_s12IdentifiableADRpzrlE6create_7contentACyxq_q0_Gx_q0_AHctFZ")
public func _shimForEachIdentifiableCreate<Data: RandomAccessCollection, Content: View>(
    _ data: Data,
    @ViewBuilder content: @escaping (Data.Element) -> Content
) -> ForEach<Data, Data.Element.ID, Content> where Data.Element: Identifiable {
    ForEach(data, content: content)
}

// MARK: PreferenceKey new requirement (iOS 26)
@_silgen_name("$s7SwiftUI13PreferenceKeyP22_preferenceValuesEqualySb5ValueQz_AFtFZTq")
public func _shimPrefEqTq<K: PreferenceKey>(_ a: K.Value, _ b: K.Value) -> Bool { false }

@_silgen_name("$s7SwiftUI13PreferenceKeyPAAE22_preferenceValuesEqualySb5ValueQz_AFtFZ")
public func _shimPrefEqDefault<K: PreferenceKey>(_ a: K.Value, _ b: K.Value) -> Bool { false }

@_silgen_name("$s7SwiftUI13PreferenceKeyPAASQ5ValueRpzrlE22_preferenceValuesEqualySbAE_AEtFZ")
public func _shimPrefEqEquatable<K: PreferenceKey>(_ a: K.Value, _ b: K.Value) -> Bool where K.Value: Equatable { a == b }

// MARK: DynamicProperty new requirement (iOS 26)
@_silgen_name("$s7SwiftUI15DynamicPropertyP20_propertyStorageSizeSiSgvgZTq")
public func _shimDPSizeTq<K: DynamicProperty>(_: K.Type) -> Int? { nil }

@_silgen_name("$s7SwiftUI15DynamicPropertyPAAE20_propertyStorageSizeSiSgvgZ")
public func _shimDPSizeDefault<K: DynamicProperty>(_: K.Type) -> Int? { nil }

// MARK: _TaskModifier2 / _TaskValueModifier2 inits (iOS 26)
@_silgen_name("$s7SwiftUI14_TaskModifier2V4name18executorPreference8priority6actionACSS_Sch_pSgScPyyYaYAcntcfC")
public func _shimTaskModifier2Init(name: String, executorPreference: (any TaskExecutor)?,
                                   priority: TaskPriority?, action: @escaping @Sendable () async -> Void) -> _TaskModifier2 {
    _TaskModifier2()
}

@_silgen_name("$s7SwiftUI19_TaskValueModifier2V2id4name18executorPreference8priority6actionACyxGx_SSSch_pSgScPyyYaYAcntcfC")
public func _shimTaskValueModifier2Init<Value: Equatable>(id: Value, name: String,
                                                          executorPreference: (any TaskExecutor)?,
                                                          priority: TaskPriority?,
                                                          action: @escaping @Sendable () async -> Void) -> _TaskValueModifier2<Value> {
    _TaskValueModifier2<Value>()
}

// MARK: Glass.clear
extension Glass {
    public static var clear: Glass { Glass() }
}
