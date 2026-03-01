categories = [
  "운동",
  "스터디",
  "게임",
  "음식/맛집",
  "문화/예술",
  "여행"
].map { |name| Category.find_or_create_by!(name: name) }

Meeting.find_or_create_by!(title: "주말 러닝 크루") do |m|
  m.description = "한강공원에서 함께 달리는 주말 러닝 모임입니다. 초보자도 환영합니다!"
  m.date = Date.new(2026, 3, 7)
  m.location = "여의도 한강공원 입구"
  m.max_participants = 20
  m.category = categories[0]
end

Meeting.find_or_create_by!(title: "사이드 프로젝트 스터디") do |m|
  m.description = "각자 사이드 프로젝트를 진행하며 서로 피드백을 주고받는 모임입니다."
  m.date = Date.new(2026, 3, 14)
  m.location = "강남역 스타벅스 3층"
  m.max_participants = 8
  m.category = categories[1]
end

Meeting.find_or_create_by!(title: "보드게임 번개") do |m|
  m.description = "퇴근 후 가볍게 보드게임 한 판! 게임은 현장에서 정합니다."
  m.date = Date.new(2026, 3, 21)
  m.location = "홍대 보드게임카페 레드버튼"
  m.max_participants = 6
  m.category = categories[2]
end
