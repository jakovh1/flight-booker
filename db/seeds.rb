# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Airport.create!(name: "Hartsfield–Jackson Atlanta International Airport", code: "ATL")
Airport.create!(name: "Beijing Capital International Airport",        code: "PEK")
Airport.create!(name: "Los Angeles International Airport",           code: "LAX")
Airport.create!(name: "Dubai International Airport",                 code: "DXB")
Airport.create!(name: "Tokyo Haneda Airport",                        code: "HND")
Airport.create!(name: "O’Hare International Airport",                code: "ORD")
Airport.create!(name: "London Heathrow Airport",                     code: "LHR")
Airport.create!(name: "Charles de Gaulle Airport",                   code: "CDG")
Airport.create!(name: "Hong Kong International Airport",             code: "HKG")
Airport.create!(name: "Singapore Changi Airport",                    code: "SIN")

Flight.create!(
  departure_airport: Airport.find_by(code: "ATL"),
  arrival_airport: Airport.find_by(code: "LAX"),
  departure_time: Time.current + 2.hours,
  flight_duration: 300
)

Flight.create!(
  departure_airport: Airport.find_by(code: "LAX"),
  arrival_airport: Airport.find_by(code: "ATL"),
  departure_time: Time.current + 5.hours,
  flight_duration: 290
)

Flight.create!(
  departure_airport: Airport.find_by(code: "PEK"),
  arrival_airport: Airport.find_by(code: "HND"),
  departure_time: Time.current + 1.day,
  flight_duration: 180
)

Flight.create!(
  departure_airport: Airport.find_by(code: "DXB"),
  arrival_airport: Airport.find_by(code: "LHR"),
  departure_time: Time.current + 3.hours,
  flight_duration: 420
)

Flight.create!(
  departure_airport: Airport.find_by(code: "ORD"),
  arrival_airport: Airport.find_by(code: "CDG"),
  departure_time: Time.current + 6.hours,
  flight_duration: 480
)

Flight.create!(
  departure_airport: Airport.find_by(code: "CDG"),
  arrival_airport: Airport.find_by(code: "ORD"),
  departure_time: Time.current + 1.day + 2.hours,
  flight_duration: 470
)

Flight.create!(
  departure_airport: Airport.find_by(code: "HKG"),
  arrival_airport: Airport.find_by(code: "SIN"),
  departure_time: Time.current + 4.hours,
  flight_duration: 240
)

Flight.create!(
  departure_airport: Airport.find_by(code: "SIN"),
  arrival_airport: Airport.find_by(code: "HKG"),
  departure_time: Time.current + 1.day,
  flight_duration: 230
)

Flight.create!(
  departure_airport: Airport.find_by(code: "LHR"),
  arrival_airport: Airport.find_by(code: "DXB"),
  departure_time: Time.current + 2.days,
  flight_duration: 415
)

Flight.create!(
  departure_airport: Airport.find_by(code: "HND"),
  arrival_airport: Airport.find_by(code: "PEK"),
  departure_time: Time.current + 3.hours,
  flight_duration: 175
)

Flight.create!(
  departure_airport: Airport.find_by(code: "ATL"),
  arrival_airport: Airport.find_by(code: "ORD"),
  departure_time: Time.current + 7.hours,
  flight_duration: 120
)

Flight.create!(
  departure_airport: Airport.find_by(code: "ORD"),
  arrival_airport: Airport.find_by(code: "ATL"),
  departure_time: Time.current + 1.day + 1.hour,
  flight_duration: 125
)

Flight.create!(
  departure_airport: Airport.find_by(code: "LAX"),
  arrival_airport: Airport.find_by(code: "SIN"),
  departure_time: Time.current + 2.days + 3.hours,
  flight_duration: 900
)

Flight.create!(
  departure_airport: Airport.find_by(code: "SIN"),
  arrival_airport: Airport.find_by(code: "LAX"),
  departure_time: Time.current + 3.days,
  flight_duration: 890
)

Flight.create!(
  departure_airport: Airport.find_by(code: "HKG"),
  arrival_airport: Airport.find_by(code: "LHR"),
  departure_time: Time.current + 1.day + 5.hours,
  flight_duration: 660
)
