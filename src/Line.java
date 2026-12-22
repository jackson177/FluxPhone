package app.flux.phone;

import android.app.*;
import android.content.*;
import android.net.*;
import android.os.*;
import android.telecom.*;
import java.util.*;

public class Line extends InCallService {
  final Recorder recorder = new Recorder();
  static Line service;
  static Live ui;
  static ArrayList<Call> lines = new ArrayList<>();
  static Map<Call, Integer> ids = new HashMap<>();
  static int counter = 0;
  static Map<Call, Integer> mixed = new HashMap<>();

  static int shapeFor(Call call, SharedPreferences p) {
    int chosen = p.getInt("incomingShape", p.getInt("shape", 0));
    if (chosen != 6) return chosen;
    Integer saved = mixed.get(call);
    if (saved != null) return saved;
    int next =
        Ring.nextShape(
            p.getInt("previousShape", -1),
            java.util.concurrent.ThreadLocalRandom.current().nextInt(42));
    mixed.put(call, next);
    p.edit().putInt("previousShape", next).apply();
    return next;
  }

  private List<?> endpoints = Collections.emptyList();

  public void onAvailableCallEndpointsChanged(List<CallEndpoint> list) {
    endpoints = new ArrayList<>(list);
  }

  int generation;

  void route(int target) {
    int token = ++generation;
    if (Build.VERSION.SDK_INT >= 34 && Modern.request(this, target, token)) return;
    legacy(target);
  }

  void legacy(int target) {
    try {
      setAudioRoute(target);
    } catch (RuntimeException failure) {
      if (ui != null) ui.toast("Couldn’t switch audio");
    }
  }

  private static final class Modern {
    static void options(Line line, List<String> names, List<Runnable> actions) {
      for (Object object : line.endpoints) {
        CallEndpoint ep = (CallEndpoint) object;
        names.add(ep.getEndpointName().toString());
        actions.add(
            () -> {
              line.generation++;
              line.requestCallEndpointChange(
                  ep,
                  line.getMainExecutor(),
                  new OutcomeReceiver<Void, CallEndpointException>() {
                    public void onResult(Void v) {}

                    public void onError(CallEndpointException error) {
                      if (ui != null) ui.toast("Couldn’t connect audio device");
                    }
                  });
            });
      }
    }

    static boolean request(Line line, int target, int token) {
      int type =
          target == 8
              ? CallEndpoint.TYPE_SPEAKER
              : target == 2
                  ? CallEndpoint.TYPE_BLUETOOTH
                  : target == 4 ? CallEndpoint.TYPE_WIRED_HEADSET : CallEndpoint.TYPE_EARPIECE;
      if (target == 5) return false;
      CallEndpoint choice = null;
      for (Object item : line.endpoints) {
        CallEndpoint ep = (CallEndpoint) item;
        if (ep.getEndpointType() == type) {
          if (choice != null) return false;
          choice = ep;
        }
      }
      if (choice == null) return false;
      try {
        Call call = main();
        line.requestCallEndpointChange(
            choice,
            line.getMainExecutor(),
            new OutcomeReceiver<Void, CallEndpointException>() {
              public void onResult(Void unused) {}

              public void onError(CallEndpointException err) {
                if (service == line && token == line.generation && main() == call && call != null)
                  line.legacy(target);
              }
            });
        return true;
      } catch (RuntimeException err) {
        return false;
      }
    }
  }

  static int state(Call c) {
    return c.getDetails().getState();
  }

  static Call main() {
    Call best = null;
    for (Call c : lines) {
      if (c.getParent() != null || state(c) == Call.STATE_DISCONNECTED) continue;
      if (state(c) == Call.STATE_RINGING) return c;
      if (best == null || state(c) != Call.STATE_HOLDING) best = c;
    }
    return best;
  }

  static String number(Call c) {
    Uri u = c.getDetails().getHandle();
    return u == null
            || c.getDetails().getHandlePresentation() != TelecomManager.PRESENTATION_ALLOWED
        ? ""
        : u.getSchemeSpecificPart();
  }

  static String name(Call c) {
    CharSequence n = c.getDetails().getContactDisplayName();
    if (n == null) n = c.getDetails().getCallerDisplayName();
    return n != null && n.length() > 0
        ? n.toString()
        : number(c).isEmpty() ? "Private number" : number(c);
  }

  Call.Callback cb =
      new Call.Callback() {
        public void onStateChanged(Call c, int s) {
          update(false);
        }

        public void onDetailsChanged(Call c, Call.Details d) {
          update(false);
        }

        public void onParentChanged(Call c, Call p) {
          update(false);
        }

        public void onChildrenChanged(Call c, List<Call> l) {
          update(false);
        }

        public void onConferenceableCallsChanged(Call c, List<Call> l) {
          update(false);
        }
      };

  public void onCallAdded(Call c) {
    super.onCallAdded(c);
    service = this;
    lines.add(c);
    ids.put(c, ++counter);
    c.registerCallback(cb);
    update(true);

    if (state(c) != Call.STATE_RINGING
        || !getSharedPreferences("phone", 0).getBoolean("compact", true)) show();
  }

  public void onCallRemoved(Call c) {
    c.unregisterCallback(cb);
    lines.remove(c);
    ids.remove(c);
    mixed.remove(c);
    update(false);
    if (Main.foreground != null) Main.foreground.load();
    super.onCallRemoved(c);
  }

  public void onCallAudioStateChanged(CallAudioState a) {
    if (ui != null) ui.audioChanged(a);
  }

  public void onBringToForeground(boolean pad) {
    show();
  }

  public void onDestroy() {
    recorder.stop(this);
    if (service == this) {
      for (Call c : lines) c.unregisterCallback(cb);
      lines.clear();
      ids.clear();
      mixed.clear();
      update(false);
      service = null;
    }
    super.onDestroy();
  }

  Intent intent() {
    return new Intent(this, Live.class)
        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_SINGLE_TOP);
  }

  void show() {
    try {
      startActivity(intent());
    } catch (RuntimeException ignored) {
    }
  }

  PendingIntent command(Call c, String action) {
    if (action.equals("answer"))
      return PendingIntent.getActivity(
          this,
          ids.get(c),
          intent().setAction(action).putExtra("id", ids.get(c)),
          PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
    return PendingIntent.getBroadcast(
        this,
        ids.get(c),
        new Intent(this, Action.class).setAction(action).putExtra("id", ids.get(c)),
        PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
  }

  void update(boolean fresh) {
    if (recorder.active()
        && (lines.size() != 1
            || main() == null
            || !recorder.owns(main())
            || state(main()) != Call.STATE_ACTIVE)) recorder.stop(this);
    Call c = main();
    if (ui != null) ui.render();
    if (Main.foreground != null) Main.foreground.updateBanner();
    NotificationManager nm = getSystemService(NotificationManager.class);
    if (c == null) {
      nm.cancel(71);
      nm.cancel(72);
      return;
    }
    boolean ring = state(c) == Call.STATE_RINGING;
    int id = ring ? 71 : 72;
    nm.cancel(ring ? 72 : 71);
    String channel = ring ? "incoming" : "active";
    NotificationChannel ch =
        new NotificationChannel(channel, ring ? "Incoming calls" : "Active calls", ring ? 4 : 3);
    ch.setSound(null, null);
    nm.createNotificationChannel(ch);
    PendingIntent open =
        PendingIntent.getActivity(
            this, 0, intent(), PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
    Person person = new Person.Builder().setName(name(c)).setImportant(true).build();
    Notification.Builder b =
        new Notification.Builder(this, channel)
            .setSmallIcon(R.drawable.mono)
            .setCategory(Notification.CATEGORY_CALL)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setContentIntent(open)
            .setVisibility(Notification.VISIBILITY_PRIVATE);
    if (!ring && state(c) == Call.STATE_ACTIVE && c.getDetails().getConnectTimeMillis() > 0)
      b.setWhen(c.getDetails().getConnectTimeMillis()).setUsesChronometer(true);
    if (ring)
      b.setStyle(
              Notification.CallStyle.forIncomingCall(
                  person, command(c, "decline"), command(c, "answer")))
          .setFullScreenIntent(open, true);
    else b.setStyle(Notification.CallStyle.forOngoingCall(person, command(c, "end")));
    try {
      nm.notify(id, b.build());
    } catch (RuntimeException ignored) {
      if (fresh) show();
    }
    if (fresh && ring && !nm.areNotificationsEnabled()) show();
  }

  void options(List<String> names, List<Runnable> actions) {
    if (Build.VERSION.SDK_INT >= 34 && !endpoints.isEmpty()) {
      Modern.options(this, names, actions);
      return;
    }
    CallAudioState a = getCallAudioState();
    if (a == null) return;
    int mask = a.getSupportedRouteMask();
    for (int route : new int[] {1, 4, 8})
      if ((mask & route) != 0) {
        names.add(route == 1 ? "Phone" : route == 4 ? "Wired headset" : "Speaker");
        actions.add(() -> legacy(route));
      }
    int count = 0;
    try {
      for (android.bluetooth.BluetoothDevice dev : a.getSupportedBluetoothDevices()) {
        names.add("Bluetooth " + (++count));
        actions.add(() -> requestBluetoothAudio(dev));
      }
    } catch (SecurityException ignored) {
    }
    if (count == 0 && (mask & 2) != 0) {
      names.add("Bluetooth");
      actions.add(() -> legacy(2));
    }
  }
}
