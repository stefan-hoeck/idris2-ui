module I18n.EN

import public HTTP.I18n.EN
import public I18n
import public Web.Async.Extra.I18n.EN

%default total

parameters {auto log : Logger JS}

  export
  [UIEN] UILocal using DOMEN ExtraEN where
    example Confirm    = "Confirm"
    example TextDialog = "Text Dialog"
