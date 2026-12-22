package app.flux.phone;

import android.app.*;
import android.content.*;
import android.net.Uri;
import java.util.*;

public final class CallbackAlarm extends BroadcastReceiver {
  static SharedPreferences data(Context c) {
    return c.getSharedPreferences("reminders", 0);
  }

  static final int flags = PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE;

  static PendingIntent alarm(Context c, int id) {
    return PendingIntent.getBroadcast(
        c, id, new Intent(c, CallbackAlarm.class).putExtra("id", id), flags);
  }

  static void schedule(Context c, int id, long when) {
    c.getSystemService(AlarmManager.class)
        .setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, when, alarm(c, id));
  }

  static void add(Context c, String name, String num, long time) {
    SharedPreferences p = data(c);
    int id = p.getInt("counter", 200) + 1;
    p.edit()
        .putInt("counter", id)
        .putLong("t" + id, time)
        .putString("n" + id, num)
        .putString("p" + id, name)
        .apply();
    schedule(c, id, time);
  }

  static ArrayList<Integer> ids(Context c) {
    ArrayList<Integer> list = new ArrayList<>();
    SharedPreferences p = data(c);
    for (String k : p.getAll().keySet())
      if (k.startsWith("t")) list.add(Integer.parseInt(k.substring(1)));
    list.sort(Comparator.comparingLong(i -> p.getLong("t" + i, 0)));
    return list;
  }

  static void remove(Context c, int id) {
    c.getSystemService(AlarmManager.class).cancel(alarm(c, id));
    data(c).edit().remove("t" + id).remove("n" + id).remove("p" + id).apply();
  }

  public void onReceive(Context c, Intent i) {
    SharedPreferences p = data(c);
    if (Intent.ACTION_BOOT_COMPLETED.equals(i.getAction())) {
      for (int id : ids(c)) schedule(c, id, p.getLong("t" + id, 0));
      return;
    }
    int id = i.getIntExtra("id", 0);
    String num = p.getString("n" + id, null);
    if (num == null) return;
    NotificationManager nm = c.getSystemService(NotificationManager.class);
    nm.createNotificationChannel(
        new NotificationChannel("callback", "Call reminders", NotificationManager.IMPORTANCE_HIGH));
    if (!nm.areNotificationsEnabled() || nm.getNotificationChannel("callback").getImportance() == 0)
      return;
    PendingIntent open =
        PendingIntent.getActivity(
            c,
            id,
            new Intent(c, Main.class)
                .setAction(Intent.ACTION_DIAL)
                .setData(Uri.fromParts("tel", num, null)),
            flags);
    Notification n =
        new Notification.Builder(c, "callback")
            .setSmallIcon(R.drawable.mono)
            .setCategory(Notification.CATEGORY_REMINDER)
            .setVisibility(Notification.VISIBILITY_PRIVATE)
            .setContentTitle("Call " + p.getString("p" + id, num))
            .setContentText("Tap to open the keypad")
            .setContentIntent(open)
            .setAutoCancel(true)
            .build();
    nm.notify(id, n);
    remove(c, id);
  }
}
