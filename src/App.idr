module App

import Examples
import I18n.EN

import Web.Async
import Web.Async.Extra.Widget

%default total

Content : Ref Tag.Body
Content = Id "content"

mainView : UILocal => Sink Example => (log : HTMLNode) -> HTMLNode

runExample : Logger JS => UILocal => Example -> AsyncStream JS [] Void
runExample x = exec (info "\{x}")

ui : Act (AsyncStream JS [] Void)
ui = Prelude.do
  L ln ls lg <- logger @{HTTPEN} @{ExtraEN} Info
  let en     := UIEN {log = lg}
  E es       <- event {fs = []} Example

  child Content (mainView ln)
  pure $ Concurrent.merge
   [ switchMap runExample es
   , ls
   ]

export covering
app : IO ()
app = runProg (exec ui >>= weakenErrors)
