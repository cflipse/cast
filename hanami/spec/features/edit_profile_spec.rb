RSpec.describe "own profile" do
  let(:profiles) { Hanami.app["relations.profiles"] }

  scenario "Editing your own profile", :db, type: :feature do
    profile = Factory[:profile] 
    login_as profile

    visit "/"
    click_on profile.display_name

    fill_in "Bio", with: "This is a test"

    click_on "Update Profile"

    pending "still need the update"
    expect(profiles.by_pk(profile.id).pluck(:bio)).to eq ["This is a test"]
  end

end
