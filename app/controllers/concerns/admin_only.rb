# Restricts a controller to the users listed in config.x.admin_users_email
module AdminOnly
  extend ActiveSupport::Concern

  included do
    include Pundit::Authorization
    rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized
    before_action :verify_user
  end

  private

  def verify_user
    if current_user.to_s.blank?
      flash[:notice] = I18n.t('admin.need_login') and raise Blacklight::Exceptions::AccessDenied
    elsif !Rails.configuration.x.admin_users_email.include?(current_user.email)
      raise Pundit::NotAuthorizedError
    end
  end

  def user_not_authorized
    flash[:alert] = "You are not authorized to perform this action."
    redirect_back_or_to(root_path, allow_other_host: false)
  end
end
