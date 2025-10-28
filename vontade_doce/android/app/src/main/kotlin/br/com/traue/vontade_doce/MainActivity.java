package br.com.traue.vontade_doce;

import android.os.Bundle;
import android.widget.ImageView;

import androidx.annotation.Nullable;

import com.yhao.floatwindow.FloatWindow;
import com.yhao.floatwindow.Screen;
 
import io.flutter.embedding.android.FlutterActivity;
import io.flutter.plugin.common.MethodChannel;

public class MainActivity extends FlutterActivity {

    private static final String CANAL = "cake_button";

    @Override
    protected void onCreate(@Nullable Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        MethodChannel channel = new MethodChannel(getFlutterEngine().getDartExecutor().getBinaryMessenger(), CANAL);

        channel.setMethodCallHandler((call, result) -> {
            switch (call.method) {
                case "mostrar":
                    if (FloatWindow.get() != null) {
                        FloatWindow.get().show();
                    } else {
                        ImageView imageView = new ImageView(getApplicationContext());
                        imageView.setImageResource(R.drawable.cupcake);
                        FloatWindow.with(getApplicationContext()).setView(imageView)
                                .setWidth(300)
                                .setHeight(Screen.width, 0.2f)
                                .setX(100)
                                .setY(Screen.height, 0.3f)
                                .setDesktopShow(true)
                                .build();

                        imageView.setOnClickListener(view -> {
                            channel.invokeMethod("tocar", null);
                        });

                        FloatWindow.get().show();
                    }
                    break;
                case "ocultar":
                    FloatWindow.get().hide();
                    break;
                case "estaMostrando":
                    if(FloatWindow.get() == null) {
                        result.success(false);
                        break;
                    }
                    result.success(FloatWindow.get().isShowing());
                    break;
                default:
                    result.notImplemented();
            }
        });
    }

    @Override
    protected void onDestroy() {
        FloatWindow.destroy();
        super.onDestroy();
    }
}









