module I18n

import public Examples
import public Web.Async.Extra.I18n

%default total

public export
interface ExtraLocal => UILocal where
  example : Example -> String

parameters {auto loc : UILocal}

  export %inline
  Interpolation Example where interpolate = example
