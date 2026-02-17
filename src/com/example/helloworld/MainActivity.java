package com.example.helloworld;

import android.app.Activity;
import android.os.Bundle;
import android.widget.TextView;
import android.view.Gravity;

public class MainActivity extends Activity {
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        TextView message = new TextView(this);

        message.setFitsSystemWindows(true);
        message.setText("Hello from Android");
        message.setTextSize(32);
        message.setGravity(Gravity.CENTER);

        setContentView(message);
    }
}
