@_exported import Corecursive
@_exported import Functor_Base_Macro
@_exported import Recursive

@attached(memberAttribute)
public macro Birecursive() = #externalMacro(module: "Birecursive_Macro", type: "Macro")
