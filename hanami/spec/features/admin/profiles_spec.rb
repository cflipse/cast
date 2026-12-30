RSpec.describe "Administering a profile", type: :feature do
  scenario "create a new profile" do
    login_as Factory[:profile, :admin]
    visit "/"

    click_on "New Profile"

    display_name = Faker::Internet.name

    fill_in "Display name", with: display_name
    fill_in "Login", with: Faker::Internet.username(separators: %w[- _])

    fill_in "Email", with: Faker::Internet.email

    fill_in "Bio", with: Faker::Lorem.paragraphs(number: 2).join("\n")

    profiles = Hanami.app["relations.profiles"]

    expect {
      click_on "Create Profile"
    }.to change { profiles.count }.by 1

    expect(page).to have_content("Created profile for #{display_name}")
  end

  scenario "Editing a profile"
end
