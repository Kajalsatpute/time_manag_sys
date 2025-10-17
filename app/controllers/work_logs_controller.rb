class WorkLogsController < ApplicationController
  def index
    @work_logs = WorkLog.all
  end

  def create
    @user = User.find(params[:user_id])
    @work_log = @user.work_logs.build(work_logs_params)
    if @work_log.save
      redirect_to @user, notice: 'Work log was successfully created.'
    else
      redirect_to @user, alert: 'Error creating work log.'
    end
  end

  private

  def work_logs_params
    params.require(:work_log).permit(:date, :hours, :note, :users_id)
  end
end
