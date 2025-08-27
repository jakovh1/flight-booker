class BookingsController < ApplicationController
  # GET /bookings or /bookings.json
  def index
    @bookings = Booking.all
  end

  def choose_flight
    redirect_to new_flight_booking_path(flight_id: params[:flight_id], passengers: params[:passengers])
  end

  # GET /bookings/1 or /bookings/1.json
  def show
    @booking = Booking.find(params[:id])
  end

  # GET /bookings/new
  def new
    @flight = Flight.includes(:departure_airport, :arrival_airport).find(params[:flight_id])
    @booking = @flight.bookings.build
    params[:passengers].to_i.times { @booking.passengers.build }
  end

  # GET /bookings/1/edit
  def edit
  end

  # POST /bookings or /bookings.json
  def create
    @flight = Flight.includes(:departure_airport, :arrival_airport).find(booking_params[:flight_id])
    @booking = @flight.bookings.build(booking_params.except(:flight_id))

    if @booking.save
      flash[:notice] = "You have just booked a flight."
      url = "localhost:3000" + flight_booking_path(@flight, @booking)
      @booking.passengers.each do |passenger|
        PassengerMailer.booking_confirmation_email(@flight, passenger, url).deliver_later
      end
      redirect_to flight_booking_path(@flight, @booking), notice: "You have just booked a flight. The booking confirmation has been sent to your e-mail address."
    else
      render :new, status: :unprocessable_state
    end
  end

  # PATCH/PUT /bookings/1 or /bookings/1.json
  def update
    respond_to do |format|
      if @booking.update(booking_params)
        format.html { redirect_to @booking, notice: "Booking was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @booking }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @booking.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /bookings/1 or /bookings/1.json
  def destroy
    @booking.destroy!

    respond_to do |format|
      format.html { redirect_to bookings_path, notice: "Booking was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_booking
      @booking = Booking.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def booking_params
      booking = params.expect(booking: [ passengers_attributes: [ [ :email, :name ] ] ])
      booking.merge(flight_id: params[:flight_id])
    end
end
