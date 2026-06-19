//import SwiftUI
//import EventKit
//import EventKitUI
//import UniformTypeIdentifiers
//import CoreTransferable
//
//// MARK: - 1. Calendar Share Item Model
//struct CalendarShareItem2: Transferable {
//    let icsData: Data
//    let fileName: String
//    
//    static var transferRepresentation: some TransferRepresentation {
//        DataRepresentation(exportedContentType: .calendarEvent) { item in
//            item.icsData
//        }
//        .suggestedFileName { item in
//            item.fileName
//        }
//    }
//}
//
//// MARK: - 2. Helper Functions
//func makeICSData2(startDate: Date, eventName: String, location: String, notes: String) -> Data? {
//    let formatter = ISO8601DateFormatter()
//    formatter.formatOptions = [.withYear, .withMonth, .withDay, .withTime, .withTimeZone]
//    formatter.timeZone = TimeZone(secondsFromGMT: 0)
//    
//    let tzFormatter = DateFormatter()
//    tzFormatter.dateFormat = "yyyyMMdd'T'HHmmss"
//    tzFormatter.timeZone = TimeZone.current
//    let tzID = TimeZone.current.identifier
//    
//    let endDate = startDate.addingTimeInterval(1800)
//    let uid = UUID().uuidString
//    
//    let icsString = """
//    BEGIN:VCALENDAR
//    VERSION:2.0
//    PRODID:-//Apple Inc.//Mac OS X 10.15//EN
//    BEGIN:VEVENT
//    UID:\(uid)
//    DTSTAMP:\(formatter.string(from: Date()))
//    DTSTART;TZID=\(tzID):\(tzFormatter.string(from: startDate))
//    DTEND;TZID=\(tzID):\(tzFormatter.string(from: endDate))
//    SUMMARY:\(eventName)
//    LOCATION:\(location)
//    DESCRIPTION:\(notes)
//    END:VEVENT
//    END:VCALENDAR
//    """
//    
//    return icsString.data(using: .utf8)
//}
//
//// MARK: - 3. Main Content View
//struct TestView: View {
//    @State private var isPressed: Int = 1
//    @State private var selectedPlace: MyPlace?
//    
//    // 외부에서 정의된 리스트를 가정 (에러 방지를 위해 예시용으로 currentList 구성)
//    var currentList: [MyPlace] {
//        switch isPressed {
//        case 1: return listAll
//        case 2: return listView
//        case 3: return listFood
//        case 4: return listActivity
//        default: return listAll
//        }
//    }
//    
//    var body: some View {
//        VStack {
//            headerView
//            categoryButtons
//            cardScrollView
//        }
//        .padding(20)
//        .sheet(item: $selectedPlace) { place in
//            ExampleSheet(place: place)
//        }
//    }
//    
//    private var headerView: some View {
//        HStack {
//            Text("포항 명소")
//                .font(.largeTitle).bold()
//                .padding(.top, 10)
//            Image(systemName: "location.fill")
//            Spacer()
//        }
//    }
//    
//    private var categoryButtons: some View {
//        HStack(spacing: 11) {
//            categoryButton(id: 1, title: "전체", icon: "globe.central.south.asia.fill")
//            categoryButton(id: 2, title: "명소", icon: "sun.haze")
//            categoryButton(id: 3, title: "맛집", icon: "fork.knife")
//            categoryButton(id: 4, title: "놀거리", icon: "gamecontroller")
//            Spacer()
//        }
//    }
//    
//    private var cardScrollView: some View {
//        ScrollViewReader { proxy in
//            ScrollView(.horizontal) {
//                LazyHStack(spacing: 20) {
//                    ForEach(Array(currentList.enumerated()), id: \.offset) { index, place in
//                        Button {
//                            self.selectedPlace = place
//                        } label: {
//                            PlaceCardView(place: place)
//                        }
//                        .buttonStyle(.plain)
//                        .containerRelativeFrame(.horizontal)
//                        .scrollTransition(.interactive, axis: .horizontal) { content, phase in
//                            content
//                                .scaleEffect(phase.isIdentity ? 1.0 : 0.85)
//                                .opacity(phase.isIdentity ? 1.0 : 0.5)
//                                .rotationEffect(.degrees(phase.isIdentity ? 0 : phase.value * 5))
//                        }
//                    }
//                }
//                .scrollTargetLayout()
//            }
//            .scrollIndicators(.hidden)
//            .scrollTargetBehavior(.viewAligned)
//            .safeAreaPadding(.horizontal, 40)
//            .onChange(of: isPressed) { oldValue, newValue in
//                withAnimation {
//                    proxy.scrollTo(currentList.count / 2, anchor: .center)
//                }
//            }
//        }
//    }
//    
//    private func categoryButton(id: Int, title: String, icon: String) -> some View {
//        Button {
//            isPressed = id
//        } label: {
//            HStack(spacing: 4) {
//                Image(systemName: icon)
//                Text(title)
//            }
//            .font(.caption).fontWeight(.semibold)
//            .frame(height: 35)
//            .padding(.horizontal, 8)
//        }
//        .buttonStyle(.borderedProminent)
//        .tint(isPressed == id ? .black : .white)
//        .foregroundStyle(isPressed == id ? .white : .black)
//        .shadow(color: .gray.opacity(0.3), radius: 1)
//    }
//}
//
//// MARK: - 4. Sub Views
//struct PlaceCardView2: View {
//    let place: MyPlace
//    
//    var body: some View {
//        VStack(alignment: .leading, spacing: 0) {
//            Image(place.picname)
//                .resizable()
//                .aspectRatio(1/1, contentMode: .fill)
//                .frame(width: 300, height: 300)
//                .clipped()
//
//            VStack(alignment: .leading, spacing: 8) {
//                Text(place.title)
//                    .font(.title2).bold()
//                    .foregroundColor(.black)
//
//                HStack(spacing: 4) {
//                    Image(systemName: "mappin.and.ellipse")
//                        .foregroundColor(.red)
//                    Text(place.address)
//                        .font(.footnote)
//                        .foregroundColor(.black)
//                }
//
//                Text(place.info)
//                    .font(.caption)
//                    .foregroundColor(.gray)
//                    .lineLimit(2)
//                    .multilineTextAlignment(.leading)
//            }
//            .padding(15)
//        }
//        .frame(width: 300)
//        .background(Color.white)
//        .clipShape(RoundedRectangle(cornerRadius: 15))
//        .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
//    }
//}
//
//// MARK: - 5. Example Sheet (Modal View)
//struct ExampleShee2t: View {
//    let place: MyPlace
//    @State private var selectedDate = Date()
//    @State private var summ: String = ""
//    @State private var showSaveAlert = false
//    @Environment(\.dismiss) var dismiss
//    
//    var body: some View {
//        NavigationStack {
//            ScrollView {
//                VStack(spacing: 25) {
//                    Text("일정 등록")
//                        .font(.title).bold()
//                        .padding(.top, 20)
//                    
//                    VStack(alignment: .leading, spacing: 8) {
//                        Text("이벤트 제목").font(.headline).bold()
//                        TextField("나만의 일정을 입력하세요", text: $summ)
//                            .padding()
//                            .background(Color(.systemGray6))
//                            .clipShape(RoundedRectangle(cornerRadius: 12))
//                    }
//                    
//                    VStack(alignment: .leading, spacing: 8) {
//                        Text("장소 정보").font(.headline).bold()
//                        VStack(alignment: .leading, spacing: 5) {
//                            Text(place.title).font(.body).bold()
//                            Text(place.address).font(.caption).foregroundColor(.secondary)
//                        }
//                        .padding()
//                        .frame(maxWidth: .infinity, alignment: .leading)
//                        .background(Color(.systemGray6))
//                        .clipShape(RoundedRectangle(cornerRadius: 12))
//                    }
//                    
//                    DatePicker("방문 일정", selection: $selectedDate)
//                        .font(.headline).bold()
//                        .datePickerStyle(.compact)
//                    
//                    Spacer(minLength: 30)
//                    
//                    // 공유 아이템 섹션
//                    EventShareView(startDate: selectedDate, eventName: place.title, place: place, summ: summ)
//                    
//                    // 저장 버튼
//                    Button {
//                        Task {
//                            let success = try? await addEvent(startDate: selectedDate)
//                            if success == true {
//                                showSaveAlert = true
//                            }
//                        }
//                    } label: {
//                        Text("캘린더에 저장")
//                            .font(.headline)
//                            .foregroundColor(.white)
//                            .frame(maxWidth: .infinity)
//                            .frame(height: 55)
//                            .background(Color.blue)
//                            .clipShape(Capsule())
//                    }
//                }
//                .padding(30)
//            }
//            .alert("저장 완료", isPresented: $showSaveAlert) {
//                Button("확인") { dismiss() }
//            } message: {
//                Text("일정이 기본 캘린더에 성공적으로 저장되었습니다.")
//            }
//        }
//    }
//    
//    // 캘린더 권한 확인 및 저장
//    func addEvent(startDate: Date) async throws -> Bool {
//        let eventStore = EKEventStore()
//        let status = EKEventStore.authorizationStatus(for: .event)
//        
//        var isAccessed = false
//        if status == .notDetermined {
//            isAccessed = try await eventStore.requestFullAccessToEvents()
//        } else {
//            isAccessed = (status == .fullAccess || status == .authorized)
//        }
//        
//        if isAccessed {
//            let event = EKEvent(eventStore: eventStore)
//            guard let defaultCalendar = eventStore.defaultCalendarForNewEvents else { return false }
//            
//            event.title = summ.isEmpty ? place.title : summ
//            event.location = place.address
//            event.startDate = startDate
//            event.endDate = startDate.addingTimeInterval(3600) // 1시간 일정
//            event.calendar = defaultCalendar
//            
//            try eventStore.save(event, span: .thisEvent)
//            return true
//        }
//        return false
//    }
//}
//
//// MARK: - 6. Event Share View (Independent)
//struct EventShareView: View {
//    let startDate: Date
//    let eventName: String
//    let place: MyPlace
//    let summ: String
//    
//    private var shareItem: CalendarShareItem? {
//        let finalTitle = summ.isEmpty ? place.title : summ
//        guard let data = makeICSData(
//            startDate: startDate,
//            eventName: finalTitle,
//            location: place.address,
//            notes: "포항 여행 일정: \(place.title)"
//        ) else { return nil }
//        
//        return CalendarShareItem(icsData: data, fileName: "\(place.title).ics")
//    }
//    
//    var body: some View {
//        if let item = shareItem {
//            ShareLink(item: item, preview: SharePreview(place.title, image: Image(systemName: "calendar"))) {
//                Label("일정 .ics 파일로 공유", systemImage: "square.and.arrow.up")
//                    .font(.subheadline)
//                    .foregroundColor(.blue)
//            }
//        }
//    }
//}
//
//#Preview {
//    TestView()
//}
