# frozen_string_literal: true

RSpec.describe "Analytics consent", type: :system do
  before { upload_theme_or_component }

  let(:banner) { ".analytics-consent" }
  let(:plausible_tag) { "script[data-analytics-consent]" }

  it "loads no analytics before the visitor chooses" do
    visit "/"

    expect(page).to have_css(banner)
    expect(page).to have_no_css(plausible_tag, visible: :all)
  end

  it "loads analytics after the visitor accepts and remembers the choice" do
    visit "/"
    find("#{banner} button", text: "Accept").click

    expect(page).to have_no_css(banner)
    expect(page).to have_css(plausible_tag, visible: :all)

    visit "/"

    expect(page).to have_css(plausible_tag, visible: :all)
    expect(page).to have_no_css(banner)
  end

  it "loads no analytics after the visitor declines and remembers the choice" do
    visit "/"
    find("#{banner} button", text: "Decline").click

    expect(page).to have_no_css(banner)
    expect(page).to have_no_css(plausible_tag, visible: :all)

    visit "/"

    expect(page).to have_css("#main-outlet")
    expect(page).to have_no_css(banner)
    expect(page).to have_no_css(plausible_tag, visible: :all)
  end

  it "reopens the banner from the privacy choices link" do
    visit "/"
    find("#{banner} button", text: "Decline").click

    expect(page).to have_no_css(banner)

    find("a[href='#privacy-choices']").click

    expect(page).to have_css(banner)
  end
end
