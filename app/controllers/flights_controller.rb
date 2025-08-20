class FlightsController < ApplicationController
  def index
    if params.except(:controller, :action).empty?
      @departure_airport_options = Airport.all.map { |airport| [ "#{airport.name} (#{airport.code})", airport.id ] }
      @arrival_airport_options = Airport.all.map { |airport| [ "#{airport.name} (#{airport.code})", airport.id ] }
      @departure_times = Flight.all.map { |flight| [ flight.departure_time.to_s, flight.departure_time.to_s ] }.uniq
      @passengers = 0
      @flight = Flight.new
    else

      @flight = Flight.build(flight_params)
      @passengers = params[:flight][:passengers] != @passengers ? params[:flight][:passengers] : @passengers

      @flights = Flight.includes(:departure_airport, :arrival_airport).where(flight_params)

      departure_airports = flight_params[:arrival_airport_id] || flight_params[:departure_time] ?
        @flights.map(&:departure_airport).uniq.map { |airport| [ "#{airport.name} (#{airport.code})", airport.id ] } :
        Airport.all.map { |airport| [ "#{airport.name} (#{airport.code})", airport.id ] }

      arrival_airports = flight_params[:departure_airport_id] || flight_params[:departure_time] ?
        @flights.map(&:arrival_airport).uniq.map { |airport| [ "#{airport.name} (#{airport.code})", airport.id ] } :
        Airport.all.map { |airport| [ "#{airport.name} (#{airport.code})", airport.id ] }


      departure_times = flight_params.except(:departure_time).empty? ?
        Flight.all.map { |flight| [ flight.departure_time.to_s, flight.departure_time.to_s ] }.uniq :
        @flights.map { |flight| [ flight.departure_time.to_s, flight.departure_time.to_s ] }.uniq


      respond_to do |format|
        format.turbo_stream { render "flights/update_flight_form", locals: { flight: @flight,
                                                                     departure_airports: departure_airports,
                                                                     arrival_airports: arrival_airports,
                                                                     departure_times: departure_times,
                                                                     search_result: @flights,
                                                                     num_tickets: @passengers
                                                                    }
                            }
      end

    end
  end

  private

  def flight_params
    params.expect(flight: [ :departure_airport_id, :arrival_airport_id, :departure_time ])
          .reject { |_, value| value.blank? }
  end
end
