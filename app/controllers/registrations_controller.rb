class RegistrationsController < ApplicationController
  def create
    user = User.new(login: params[:login], password: params[:password])

    if user.save
      redirect_to login_path, notice: "Реєстрація успішна! Увійдіть."
    else
      flash[:alert] = "Помилка: логін уже існує або некоректні дані."
      redirect_to login_path
    end
  end
end
