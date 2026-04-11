class TripsController < ApplicationController
  before_action :authenticate_user!
  def new
    @trip = Trip.new
  end

  def create
    @trip = current_user.trips.build(trip_params)
    _question_to_ai = "Begin from #{@trip.start_location} on budget #{@trip.budget} euros duration: #{@trip.total_days} days find the trip that fit to budget"
    @trip.itinerary = " AI processing ..#{@trip.start_location}}."
    if trip.save
      redirect_to @trip
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @trip = Trip.find(params[:id])
  end

  private

  def trip_params
    params.require(:trips).permit(:start_location, :total_days, :budget)
  end
end
