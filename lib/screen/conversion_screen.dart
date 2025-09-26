import 'package:currency_converter_flutter_app/api_services/getConvertionRates.dart';
import 'package:currency_converter_flutter_app/api_services/get_currency_repo_impl.dart';
import 'package:flutter/material.dart';

class ConversionScreen extends StatefulWidget {
  const ConversionScreen({super.key});

  @override
  State<ConversionScreen> createState() => _ConversionScreenState();
}

class _ConversionScreenState extends State<ConversionScreen> {
  final TextEditingController amountController = TextEditingController();
  String fromCurrency = 'usd';
  String toCurrency = 'inr';
  double? result;

  final currencyNames = GetCurrencyRepoImpl().repoResponse;
  final rates = GetConversionRates().repoResponse;

  void convertCurrency() {
    final amount = double.tryParse(amountController.text);
    if (amount == null) return;

    final fromRate = rates[fromCurrency]!;
    final toRate = rates[toCurrency]!;

    final inEur = amount / fromRate;
    final converted = inEur * toRate;

    setState(() {
      result = converted;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currencies = currencyNames.keys.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Currency Converter'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter amount',
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField(
              value: fromCurrency,
              items: currencies.map((code) {
                return DropdownMenuItem(
                  value: code,
                  child: Text('${code.toUpperCase()} - ${currencyNames[code]}'),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  fromCurrency = value!;
                });
              },
              decoration: const InputDecoration(labelText: 'From'),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField(
              value: toCurrency,
              items: currencies.map((code) {
                return DropdownMenuItem(
                  value: code,
                  child: Text('${code.toUpperCase()} - ${currencyNames[code]}'),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  toCurrency = value!;
                });
              },
              decoration: const InputDecoration(labelText: 'To'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: convertCurrency,
              child: const Text('Convert'),
            ),
            const SizedBox(height: 20),
            if (result != null)
              Text(
                'Converted Amount: ${result!.toStringAsFixed(2)} $toCurrency',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}

