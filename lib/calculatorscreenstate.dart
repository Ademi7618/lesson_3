import 'package:flutter/material.dart';
import 'package:lesson_3/main.dart';

class CalculatorScreenState extends State<CalculatorScreen> {
  TextEditingController firstController = TextEditingController();
  TextEditingController secondController = TextEditingController();

  double result = 0;

  double get firstValue => double.tryParse(firstController.text) ?? 0;
  double get seconValue => double.tryParse(secondController.text) ?? 0;

  void resetCalculator() {
    setState(() {
      firstController.clear();
      secondController.clear();
      result = 0;
    });
  }

  //------------Первое число!----------//
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mini - Calculator'), centerTitle: true,backgroundColor: const Color.fromARGB(255, 1, 69, 80),),
      body: Container(
        decoration: BoxDecoration(
      image: DecorationImage(
        image: AssetImage('assets/leaves.jpg'), 
        fit: BoxFit.cover,
      ),
    ),
        child: Center(
          child: SizedBox(
            width:250,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: firstController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "первое число",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 18),
          
                //------------Вторая число!-------//
                TextField(
                  controller: secondController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "вторая число",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 18),
          
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor:  const Color.fromARGB(255, 251, 154, 154)),
                      onPressed: () {
                        setState(() {
                          result = firstValue + seconValue;
                        });
                      },
                      child: Text('+', style: TextStyle(fontSize: 15)),
                    ),

                       //--------------Вычитание-------------//
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 6, 83, 92)),
                      onPressed: resetCalculator,
                      child: Text('Сброс', style: TextStyle(fontSize: 15)),
                    ),
          
                    // ------------Слижение----------//
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor:  const Color.fromARGB(255, 251, 154, 154)),
                      onPressed: () {
                        setState(() {
                          result = firstValue - seconValue;
                        });
                      },
                      child: Text('-', style: TextStyle(fontSize: 15)),
                    ),
          
                 


                  ]),
                            
                    SizedBox(height: 15),

                       Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
          
                    //---------Умножение-------//
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor:  const Color.fromARGB(255, 251, 154, 154)),
                      onPressed: () {
                        setState(() {
                          result = firstValue * seconValue;
                        });
                      },
                      child: Text('*', style: TextStyle(fontSize: 15)),
                    ),
          
                    //------- Деление--------//
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 251, 154, 154)),
                      onPressed: () {
                        setState(() {
                          if (seconValue == 0) {
                            result = 0;
                          }else{
                            result = firstValue / seconValue;
                          }
                        });
                      },
                      child: Text('/', style: TextStyle(fontSize: 15)),
                    ),
                  ],
                ),
          
                SizedBox(height: 18),
              
          
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 212, 216, 218),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'результат: $result',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
