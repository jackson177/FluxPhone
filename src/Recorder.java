package app.flux.phone;

import android.content.*;
import android.media.*;
import android.telecom.*;
import java.io.*;
import java.text.SimpleDateFormat;
import java.util.*;

final class Recorder {
  static final String CAPTURE = "android.permission.CAPTURE_AUDIO_OUTPUT";
  private MediaRecorder writer;
  private File temp;
  private Call owner;

  static File library(Context context) {
    return new File(context.getNoBackupFilesDir(), "calls");
  }

  boolean active() {
    return writer != null;
  }

  boolean owns(Call call) {
    return active() && call == owner;
  }

  boolean start(Live page, Call call) {
    if (active()
        || Line.main() != call
        || Line.state(call) != Call.STATE_ACTIVE
        || Line.lines.size() != 1) return false;
    if (!page.ok(CAPTURE) || !page.ok(android.Manifest.permission.RECORD_AUDIO)) return false;
    File dir = library(page);
    if (!dir.isDirectory() && !dir.mkdirs()) return false;
    MediaRecorder next = null;
    try {
      temp = File.createTempFile("pending-", ".part", dir);
      next = new MediaRecorder(page.getApplicationContext());
      next.setAudioSource(MediaRecorder.AudioSource.VOICE_CALL);
      next.setOutputFormat(MediaRecorder.OutputFormat.MPEG_4);
      next.setAudioEncoder(MediaRecorder.AudioEncoder.AAC);
      next.setAudioChannels(1);
      next.setAudioSamplingRate(16000);
      next.setAudioEncodingBitRate(64000);
      next.setOutputFile(temp);
      next.setOnErrorListener(
          (r, w, e) -> {
            if (writer == r) {
              stop(page);
              if (Line.ui != null) Line.ui.recordChanged();
            }
          });
      next.prepare();
      next.start();
      writer = next;
      owner = call;
      return true;
    } catch (IOException | RuntimeException e) {
      if (next != null)
        try {
          next.release();
        } catch (RuntimeException ignored) {
        }
      if (temp != null) temp.delete();
      temp = null;
      return false;
    }
  }

  void stop(Context context) {
    if (!active()) return;
    MediaRecorder r = writer;
    File file = temp;
    writer = null;
    owner = null;
    temp = null;
    boolean good = false;
    try {
      r.stop();
      good = file.length() > 0;
    } catch (RuntimeException ignored) {
    } finally {
      try {
        r.release();
      } catch (RuntimeException ignored) {
      }
    }
    File target =
        new File(
            library(context),
            new SimpleDateFormat("yyyy-MM-dd HH-mm-ss-SSS", Locale.US).format(new Date()) + ".m4a");
    boolean saved = good && file.renameTo(target);
    if (!saved) file.delete();
    android.widget.Toast.makeText(
            context,
            saved ? "Saved in Call recordings" : "Recording stopped without a usable file",
            android.widget.Toast.LENGTH_SHORT)
        .show();
  }
}
