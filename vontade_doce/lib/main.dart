import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vondade de um docinho',
      theme: ThemeData(
        primaryColor: Colors.pink[200],
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Home(),
    );
  }
}

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int contador = 0;
  MaterialColor cor = Colors.red;
  bool mostrando = false;
  static const plataform = const MethodChannel('cake_button');

  @override
  void initState() {
    super.initState();

    plataform.setMethodCallHandler((call) {
      if (call.method == 'tocar') {
        setState(() {
          contador++;
        });
      }
      return;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Vontae de comer doce'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(
            '$contador vezes',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 50),
          ),
          SizedBox(
            height: 30,
          ),
          Icon(
            Icons.lightbulb,
            color: cor,
            size: 80,
          ),
          SizedBox(
            height: 30,
          ),
          RaisedButton(
            child: Text(mostrando ? 'Ocultar' : 'Mostrar'),
            onPressed: () async {
              if (mostrando) {
                plataform.invokeMethod('ocultar');
                _mudaCorLampada();
              } else {
                plataform.invokeMethod('mostrar');
                _mudaCorLampada();
              }
            },
          ),
          RaisedButton(
            child: Text('Zerar contador'),
            onPressed: () {
              mostraMsgConfirmacao(context);
            },
          ),
        ]),
      ),
    );
  }

  Future<void> _mudaCorLampada() async {
    plataform.invokeMethod('estaMostrando').then((value) {
      setState(() {
        mostrando = value;
        cor = value ? Colors.green : Colors.red;
      });
    });
  }

  mostraMsgConfirmacao(BuildContext context) {
    Widget btnCancelar = FlatButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        child: Text('Não'));

    Widget btnConfirmar = FlatButton(
        onPressed: () {
          setState(() {
            contador = 0;
          });
          Navigator.of(context).pop();
        },
        child: Text(
          'Sim',
          style: TextStyle(color: Colors.red),
        ));

    AlertDialog alerta = AlertDialog(
      title: Text('Tem certeza?'),
      content: Text('Você realmente quer zerar este contador?'),
      actions: [btnCancelar, btnConfirmar],
    );

    showDialog(
      context: context,
      builder: (context) {
        return alerta;
      },
    );
  }
}
