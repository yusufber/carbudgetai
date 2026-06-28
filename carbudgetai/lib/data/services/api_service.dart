import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:io';
import '../models/car_valuation_model.dart';

class ApiService {
  final String _baseUrl = 'http://72.61.176.130:5000';

  Future<CarValuationModel> analyzeVehicleImage(File image) async {
    try {
      final request = http.MultipartRequest('POST', Uri.parse('$_baseUrl/ai/valuation'));
      
      // Add the image file
      request.files.add(await http.MultipartFile.fromPath('image', image.path));
      
      // Set headers (mocking auth for now as we haven't integrated global token storage)
      request.headers['Authorization'] = 'Bearer dummy-token';
      request.headers['Accept-Language'] = 'tr';

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // AI returns a JSON string inside the 'valuation' field
        final String rawValuation = data['valuation'];
        
        // Clean the string if AI wrapped it in markdown code blocks
        final String cleanJson = rawValuation.replaceAll('```json', '').replaceAll('```', '').trim();
        final Map<String, dynamic> valuationMap = jsonDecode(cleanJson);

        return CarValuationModel(
          brandAndModel: valuationMap['brandAndModel'] ?? "Bilinmiyor",
          yearEstimate: valuationMap['yearEstimate'] ?? "-",
          minPrice: valuationMap['minPrice'] ?? "0",
          maxPrice: valuationMap['maxPrice'] ?? "0",
        );
      } else {
        throw Exception("Analiz başarısız oldu (Hata: ${response.statusCode})");
      }
    } catch (e) {
      throw Exception("Araç analizi sırasında hata oluştu: ${e.toString()}");
    }
  }
}
