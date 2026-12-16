# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Admin login" do
  it "Shows admin login to anonymous users" do
    visit admin_root_path
    expect(page).to have_button("Sign in with a passkey")
  end

  it "Shows dashboard to known users" do
    sign_in_admin
    visit admin_root_path
    expect(page).to have_current_path(admin_dashboard_path)
  end
end
