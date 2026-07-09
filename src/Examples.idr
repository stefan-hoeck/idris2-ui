module Examples

import Derive.Prelude
import Derive.Finite

%default total
%language ElabReflection

public export
data Example : Type where
  Confirm    : Example
  TextDialog : Example

%runElab derive "Example" [Show,Eq,Ord,Finite]
