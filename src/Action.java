package app.flux.phone;

import android.content.*;
import android.telecom.Call;

public class Action extends BroadcastReceiver {
  public void onReceive(Context ctx, Intent i) {
    Call c = Line.main();
    if (c == null
        || Line.service == null
        || !Integer.valueOf(i.getIntExtra("id", -1)).equals(Line.ids.get(c))) return;
    if (Line.state(c) == Call.STATE_RINGING) {
      if ("answer".equals(i.getAction())) {
        c.answer(0);
        Line.service.show();
      } else if ("decline".equals(i.getAction())) c.reject(false, null);
    } else if ("end".equals(i.getAction())) c.disconnect();
  }
}
