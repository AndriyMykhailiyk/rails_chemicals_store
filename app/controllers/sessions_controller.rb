class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(login: params[:login])

    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to products_path
    else
      flash[:alert] = "Невірний логін або пароль"
      render :new
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "Ви вийшли з акаунту"
  end
end
