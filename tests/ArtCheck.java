package app.flux.phone;

final class ArtCheck {
  public static void main(String[] args) {
    for (int p = 1; p <= 950; p++) assert Artwork.avatarPixels(p) >= p;
    int count = 0;
    for (int w : new int[] {100, 720, 1080, 1440, 2048, 4032, 8000})
      for (int h : new int[] {80, 720, 1080, 2400, 3200, 4032, 8000}) {
        double ratio = Artwork.ratio(w, h, 3200);
        assert ratio <= 1 && ratio > 0;
        assert ratio * w * h * ratio <= 5200001;
        assert Math.max(w, h) * ratio <= 3200.1;
        count++;
      }
    float last = 0;
    for (int n = 0; n <= 100; n++) {
      float x = Artwork.reveal(n * .01f);
      assert x >= last && x <= 1;
      last = x;
    }
    assert last == 1;
    System.out.println(count + " image dimensions, avatar sizing and reveal progress passed");
  }
}
