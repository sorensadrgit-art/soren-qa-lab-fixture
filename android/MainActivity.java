package dev.sorenqa.fixture;
import android.app.Activity;
import android.os.Bundle;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Button;
import android.view.Gravity;
public class MainActivity extends Activity {
    private int count = 0;
    @Override public void onCreate(Bundle b) {
      super.onCreate(b);
      LinearLayout layout = new LinearLayout(this);
      layout.setOrientation(LinearLayout.VERTICAL);
      layout.setGravity(Gravity.CENTER);
      TextView title = new TextView(this); title.setText("QA fixture"); title.setTextSize(24);
      TextView value = new TextView(this); value.setText("Count: 0"); value.setTextSize(18);
      Button button = new Button(this); button.setText("Increment");
      button.setOnClickListener(v -> value.setText("Count: " + (++count)));
      layout.addView(title); layout.addView(value); layout.addView(button); setContentView(layout);
    }
}
