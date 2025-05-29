class DashboardController < ApplicationController
  def index
    @sensor_data = SensorDatum.order(created_at: :desc).limit(20)
  end
end

