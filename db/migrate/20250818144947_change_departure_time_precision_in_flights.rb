class ChangeDepartureTimePrecisionInFlights < ActiveRecord::Migration[8.0]
  def change
    change_column :flights, :departure_time, :datetime, null: false, precision: 0
  end
end
