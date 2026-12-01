Factory.define :episode do |f|
  f.association(:podcast)

  f.name { fake(:hipster, :sentence) }
  f.published { fake :time, :backward, days: 30 }
  f.sequence(:slugs) { |n| ["slug-#{n}"] }

  f.timestamps

  f.trait :deleted do |x|
    x.deleted_at { fake :time, :backward, days: 3 }
  end

  f.trait :draft do |x|
    x.published { nil }
  end

  f.trait :audio do |x|
    x.audio_data do
      {
         "id": "episode/c37e25ba-6f4f-482c-9874-91e63b76212e/audio/1d6e38ca1f51222d1cc37cee165fd5f5.mp3",
        "storage": "store",
        "metadata": {
          "size":81794243,
          "duration":6619,
          "filename": "DragonKingTalk 10 Halflings.mp3",
          "mime_type":"audio/mpeg"
        }
      }
    end
  end
end
