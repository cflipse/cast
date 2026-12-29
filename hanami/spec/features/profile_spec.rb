RSpec.describe "profile", type: :feature do
  scenario "Editing your own profile" do
    profile = Factory[:profile, bio: "original bio"]
    login_as profile

    visit "/"
    click_on profile.display_name

    fill_in "Bio", with: "This is a test"
    click_on "Update Profile"

    bio = Hanami.app["relations.profiles"].by_pk(profile.id)
      .pluck(:bio).first

    expect(bio).to eq("This is a test")
  end
end
