from flask import Flask, request, jsonify
from flask_cors import CORS

app = Flask(__name__)
CORS(app)  # allow frontend to connect

# Simple formula-based carbon estimation
def estimate_carbon(area_ha, biomass, soil_carbon):
    # Total carbon = biomass + soil carbon (simplified for prototype)
    total_carbon = biomass + soil_carbon
    carbon_credits = total_carbon * 3.67  # convert to CO2 equivalent
    return carbon_credits

@app.route('/estimate', methods=['POST'])
def estimate():
    data = request.get_json()
    area = data.get("area_ha", 0)
    biomass = data.get("biomass", 0)
    soil_carbon = data.get("soil_carbon", 0)

    credits = estimate_carbon(area, biomass, soil_carbon)

    return jsonify({
        "area_ha": area,
        "biomass": biomass,
        "soil_carbon": soil_carbon,
        "carbon_credits": credits,
        "status": "Verified" if credits > 0 else "Rejected"
    })

if __name__ == '__main__':
    app.run(debug=True, port=5000)

