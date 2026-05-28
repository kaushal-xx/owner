class DashboardController < ApplicationController
  def index
    @account = Current.account
    @properties_count = @account&.properties&.count || 0
    @units_count = @account&.units&.count || 0
    @renters_count = @account&.renters&.count || 0
    @open_requests_count = @account&.maintenance_requests&.open&.count || 0
    @unpaid_invoices_count = @account&.invoices&.where(status: [ :issued, :partially_paid, :overdue ])&.count || 0
  end
end
