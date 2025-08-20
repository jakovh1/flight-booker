class AddBookingRefToPassengersAndRemoveColumnFromBookings < ActiveRecord::Migration[8.0]
  def change
    add_reference :passengers, :booking, null: false, foreign_key: { on_delete: :cascade }
    remove_column :bookings, :passenger_id, :integer
    remove_column :bookings, :passenger
  end
end
