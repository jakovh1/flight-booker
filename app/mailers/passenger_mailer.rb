class PassengerMailer < ApplicationMailer
  def booking_confirmation_email(flight, passenger, url)
    @flight = flight
    @passenger = passenger
    @url = url

    mail(to: passenger.email, subject: "Booking Confirmation")
  end
end
