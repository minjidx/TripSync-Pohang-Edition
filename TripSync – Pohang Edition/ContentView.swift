import SwiftUI
import EventKit
import EventKitUI
import UniformTypeIdentifiers
import CoreTransferable

struct ContentView: View {
    @State private var showingSheet = false //모달 뷰 변수
    @State private var isPressed: Int = 1 //카테고리 선택 변수
    @State private var listReset = false //리스트 리셋변수 (카테고리 변경 시 리스트가운데 오도록함)
    @State public var listNum: Int = 0 //리스트 갯수 저장 변수
    
    //선택장소 저장 변수
    @State private var selectedPlace: MyPlace?
   
    
    
    //카테고리 리스트 스위치 변수
    var currentList: [MyPlace] {
        switch isPressed {
        case 1: return listAll
        case 2: return listView
        case 3: return listFood
        case 4: return listActivity
        default: return listAll
        }
    }
    
    //메인바디
    var body: some View {
        VStack {
            
            headerView
            
            categoryButtons
            
            cardScrollView
            
//            HStack {
//                Button{
//                    
//                }label: {
//                    Text("검색")
//                }
//                
//                Button{
//                    
//                }label:{
//                    Text("내카드")
//                }
//                
//                Button{
//                    
//                }label:{
//                    Text("dma?")
//                }
//                
//                
//            }
            
        }
        .padding(20)
        
        
        
        .sheet(item: $selectedPlace) { place in
            ExampleSheet(place: place)
        }
    }
    
  
    //포항 명소 헤더
    private var headerView: some View {
        HStack {
            Text("포항 명소")
                .font(.largeTitle)
                .bold()
                .padding(.top, 10)
            Image(systemName: "location.fill")
            Spacer()
        }
    }
    
    //카테고리 버튼
    private var categoryButtons: some View {
        HStack(spacing: 11) {
            categoryButton(id: 1, title: "전체", icon: "globe.central.south.asia.fill")
            categoryButton(id: 2, title: "명소", icon: "sun.haze")
            categoryButton(id: 3, title: "맛집", icon: "fork.knife")
            categoryButton(id: 4, title: "놀거리", icon: "gamecontroller")
            Spacer()
        }
        .animation(.easeInOut(duration: 0.2), value: isPressed) //inout 애니메이션
    }
    
    //스크롤 뷰 (카드뷰)
    private var cardScrollView: some View {
        ScrollViewReader { proxy in
            ScrollView(.horizontal) {
                LazyHStack(spacing: 20) {
                    ForEach(Array(currentList.enumerated()), id: \.offset) { index, place in
                        Button {
                            //누르면 캘린더 저장 기능 올라옴
                            self.selectedPlace = place
                            
                        } label: {
                            PlaceCardView(place: place)
                        }
                        .buttonStyle(.plain)                         .containerRelativeFrame(.horizontal)
                        .scrollTransition(.interactive, axis: .horizontal) { content, phase in
                            content
                                .scaleEffect(phase.isIdentity ? 1.0 : 0.85) //양 옆 카드 사이즈 조절
                                .opacity(phase.isIdentity ? 1.0 : 0.5) //양 옆 카드 오퍼시티
                                .rotationEffect(.degrees(phase.isIdentity ? 0 : phase.value * 5)) //양 옆 카드 회전
                        }
                        .onAppear {
                            if index == 0 { proxy.scrollTo(currentList.count/2) } //시작시 리스트 중간으로 감
                        }
                    }
                }
                .scrollTargetLayout()
            }
            .scrollIndicators(.hidden)
            .scrollTargetBehavior(.viewAligned)
            .safeAreaPadding(.horizontal, 40)
            .onChange(of: isPressed) { // 카테고리 변경 시 스크롤 초기화
                //proxy.scrollTo(currentList.count/2, anchor: .center) //애니메이션 없음
                withAnimation { //애니메이션 있음
                    proxy.scrollTo(currentList.count/2, anchor: .center) //카테고리 바뀌면 리스트 중간으로 가도록함
                }
            }
        }
    }
    
    // 카테고리 버튼 생성 함수
    private func categoryButton(id: Int, title: String, icon: String, width: CGFloat = 30) -> some View {
        Button {
            isPressed = id
            listReset = true
        } label: {
            HStack(spacing: 2) {
                Image(systemName: icon)
                Text(title)
                  
            }
            .font(.caption)
            .fontWeight(.semibold)
            //.frame(width:50)
            .frame(height: 35)
            .padding(.horizontal, 5)
        }
        .buttonStyle(.borderedProminent)
        .tint(isPressed == id ? .black : .white)
        .foregroundStyle(isPressed == id ? .white : .black) //카테고리 선택하면 색 바뀌게
        .shadow(color: .gray.opacity(0.3), radius: 1)
    }
}

//카드
struct PlaceCardView: View {
    let place: MyPlace
    
    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            Image(place.picname) //이미지
                .resizable()
                .aspectRatio(1/1, contentMode: .fill)
                .frame(width: 300, height: 300)
                .clipped()

            VStack(alignment: .leading, spacing: 5) {
                Text(place.title) //장소이름
                    .font(.title2)
                    .foregroundColor(.black)
                    .bold()

                HStack(spacing: 4) {
                    Image(systemName: "mappin.and.ellipse")
                        .foregroundColor(.red)
                    Text(place.address) //주소
                        .font(.footnote)
                        .foregroundColor(.black)
                }

                Text(place.info) //정보
                    .font(.caption)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.leading) //왼쪽정렬
            }
            .padding(.horizontal, 12)
            .padding(.top, 14)
            .padding(.bottom, 20)
        }
        .frame(width: 300)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 12)) //네모 둥글게
        .shadow(color: .black.opacity(0.15), radius: 10, x: 2, y: 4) //바깥 카드 그림자 생성
    }
}



//예시 모달뷰
struct ExampleSheet: View {
    
    let place: MyPlace //앞서 저장된 장소 정보
    //날짜 선택
    @State private var selectedDate = Date()
    @State private var isSaving = false
    @Environment(\.dismiss) var dismiss //이벤트 저장
    @State private var Summ: String = "" //이벤트 제목 입력 변수
    @State private var memo: String = "" //이벤트 제목 입력 변수
    // startDate: Date, eventName: String
    
    @State private var showingAlert: Bool = false //알람 띄우는 변수
    @State private var sharePressed: Bool = false //share btn
   
    var body: some View {
        NavigationStack{
            
            VStack {
                HStack {
                    //닫기 버튼
                    Button{
                        dismiss()
                    }label: {
                        Image(systemName: "xmark.square")
                            .font(.system(size: 30))
                            .foregroundColor(Color.black)
                    }
                    
                    
                    Spacer()
                    if let icsFile = makeICS() {
                        ShareLink(
                            item: icsFile,
                            preview: SharePreview(
                                "\(Summ.isEmpty ? place.title : Summ).ics",
                                icon: Image(systemName: "calendar")
                            )
                        ) {
                            Image(systemName: "square.and.arrow.up")
                                .font(.system(size: 30))
                                .foregroundColor(.black)
                        }
                        .simultaneousGesture(
                            TapGesture().onEnded {
                                Task{
                                    let title = Summ.isEmpty ? place.title : Summ
                                    let success = try? await addEvent(startDate: selectedDate, eventName: title)
                                    if success == true {
                                        showingAlert = true
                                        
                                    }
                                }
                            })
//                        .alert("SHARE", isPresented: $showingAlert){
//                            Button("OK"){
//                                //dismiss()
//                            }
//                        }message: {
//                            Text("공유 및 저장되었습니다.")
//                        }
//                        
                    }
                }.padding(10)
                    .padding(.top,10)
                
//                    ShareLink(
//                        item: Image(place.picname),
//                        preview: SharePreview(
//                            place.title,
//                            image: Image(place.picname)
//                        )
//                    ){
//                        
//                    }
//                }
                Text("일정 등록")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.top,5)
                
                HStack { //이벤트 제목
                    Text("이벤트 제목")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Spacer()
                    
                }.padding(.top, 5)
                
                //제목설정
                TextField("이벤트 제목을 입력하세요", text: $Summ)
                    .font(.headline)
                    .padding()
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                    .padding(.bottom, 15)
                
                //장소
                HStack { //장소 제목
                    Text("장소")
                        .font(.title2)
                        .fontWeight(.bold)
                    Spacer()
                   
                }
                
                VStack(alignment: .leading){
                    Text(place.title)
                    Text(place.address)
                }
                    .frame(maxWidth: .infinity, minHeight: 100, alignment: .leading) //화면 크기에 맞춰서 프레임 좌측정렬
                    .padding(.leading, 20) //곡선만큼 여백줌
                    .font(.default)
                    .fontWeight(.semibold)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                    .padding(.bottom, 30)
                    .multilineTextAlignment(.leading)
                
            
                
//                //주소
//                HStack { //주소 제목
//                    Text("주소")
//                        .font(.title2)
//                        .fontWeight(.bold)
//                    Spacer()
//                   
//                }
//                
//                Text(place.address)
//                    .frame(maxWidth: .infinity, minHeight: 60, alignment: .leading) //화면 크기에 맞춰서 프레임 좌측정렬
//                    .padding(.leading, 20) //곡선만큼 여백줌
//                    .font(.title3)
//                    .fontWeight(.semibold)
//                    .background(Color(.systemGray6))
//                    .clipShape(Capsule())
//                    .padding(.bottom, 30)
//                    .multilineTextAlignment(.leading)
                   
            
                //일정
                DatePicker("일정", selection: $selectedDate)
                    .font(.title2)
                    .fontWeight(.bold)
                    .datePickerStyle(.compact)
                    .padding(.bottom, 10)
               
                //메모
                HStack { //이벤트 제목
                    Text("메모")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Spacer()
                    
                }.padding(.top, 10)
                
                //제목설정
                TextField("메모", text: $memo)
                    .font(.headline)
                    .padding()
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                    .padding(.bottom, 15)
                
                
                //저장버튼
                Button{
                    Task {
                    // 제목이 없으면 장소명, 있으면 입력값으로 저장
                        let title = Summ.isEmpty ? place.title : Summ
                        let success = try? await addEvent(startDate: selectedDate, eventName: title)
                        if success == true {
                            showingAlert = true
                            
                        }
//                    try? await addEvent(startDate: selectedDate, eventName: title)
                      
                        
                    //dismiss() // 저장 후 시트 닫기
                }}
                label: {
                    Text("저장")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                        .frame(width: 110, height: 45)
                        .background(.ultraThinMaterial)
                        .background(Color(.systemGray6))
                        .buttonStyle(.glass)
                        .clipShape(Capsule())
                        .overlay(Capsule().stroke(Color.gray.opacity(0.3), lineWidth: 1))
                    
                }
               
                
                Spacer()
            }.padding(30)
            //알람 띄우기
                .alert("SAVE", isPresented: $showingAlert){
                    Button("OK"){
                        //dismiss()
                    }
                }message: {
                    Text("캘린더에 저장되었습니다.")
                }
        }
        
    }
    
    //캘린더 접근 권한 설정
    func isAccessPermission(store: EKEventStore) async throws -> Bool {
            let status = EKEventStore.authorizationStatus(for: .event)
            switch status {
            case .notDetermined: return try await store.requestFullAccessToEvents()
            case .fullAccess, .authorized: return true
            default: return false
            }
        }
    
    struct ICSFile: Transferable{
        let data: Data
        
        static var transferRepresentation: some TransferRepresentation {
            DataRepresentation(exportedContentType: UTType(filenameExtension: "ics")!) { item in
                        item.data

        }
        }
    }
    struct CalendarShareItem: Transferable{
        let icsData: Data
        let fileName: String
        
        static var transferRepresentation: some TransferRepresentation {
            DataRepresentation(exportedContentType: .init(filenameExtension: "ics")!) { item in
                item.icsData
            }
        }
    }

//    //날짜, 이름, 장소, 메모
//    func makeICSData(startDate: Date, eventName: String, location: String, notes: String) -> Data? {
//        let formatter = ISO8601DateFormatter()
//        formatter.formatOptions = [.withYear, .withMonth, .withDay, .withTime, .withTimeZone]
//        formatter.timeZone = TimeZone(secondsFromGMT: 0)
//        
//        let tzFormatter = DateFormatter()
//        tzFormatter.dateFormat = "yyyyMMdd'T'HHmmss"
//        tzFormatter.timeZone = TimeZone.current
//        let tzID  = TimeZone.current.identifier
//        
//        let endDate = startDate.addingTimeInterval(1800)
//        let uid = UUID().uuidString
//        
//        let icsString = """
//        BEGIN:VCALENDAR
//        VERSION:2.0
//        PRODID:- //
//        BEGIN:VEVENT
//        UID:\(uid)
//        DTSTAMP:\(formatter.string(from: Date()))
//        DTSTART:\(formatter.string(from: startDate))
//        DTSTART;TZID=\(tzID):\(tzFormatter.string(from: startDate))
//        DTEND:\(formatter.string(from: endDate))
//        SUMMARY:\(eventName)
//        LOCATION:\(location)
//        DESCRIPTION:\(notes)
//        END:VEVENT
//        END:VCALENDAR
//        """
//        
//        return icsString.data(using: .utf8)
//    }



    
    func makeICS() -> ICSFile? {
        let tzFormatter = DateFormatter()
        tzFormatter.timeZone = TimeZone(identifier: "Asia/Seoul")
        tzFormatter.dateFormat = "yyyyMMdd'T'HHmmss"
        
        let tzID = "Asia/Seoul"
        let startDate = tzFormatter.string(from: selectedDate)
        let endDate = selectedDate.addingTimeInterval(1800)
        let finalTitle = Summ.isEmpty ? place.title : Summ
//        let finalmemo = memo.isEmpty ? "설명 없음" : memo
        
        let icsString = """
            BEGIN:VCALENDAR
            VERSION:2.0
            PRODID:-//YourApp//YourApp//EN
            BEGIN:VEVENT
            UID:\(UUID().uuidString)
            DTSTAMP:\(tzFormatter.string(from: Date()))
            DTSTART;TZID=\(tzID):\(tzFormatter.string(from: selectedDate))
            DTEND;TZID=\(tzID):\(tzFormatter.string(from: endDate))
            SUMMARY:\(finalTitle)
            LOCATION:\(place.address)
            DESCRIPTION:포항 여행 일정: \(place.title)\\n\(memo)
            END:VEVENT
            END:VCALENDAR
            """
        
        guard let data = icsString.data(using: .utf8) else { return nil }
           return ICSFile(data: data)
        
    }
    
    
    
    //캘린더에 이벤트 저장
    func addEvent(startDate: Date, eventName: String) async throws -> Bool {
        let eventStore = EKEventStore()
        let isAccessed = try await isAccessPermission(store: eventStore) //권한 받았는지 확인
        
        //권한 받았으면
        if isAccessed {
            let event = EKEvent(eventStore: eventStore)
            guard let defaultCalendar = eventStore.defaultCalendarForNewEvents else {//기본캘린더 접근
                print("기본 캘린더를 찾을 수 없습니다.")
                return false
            }
            
            //이벤트 제목 (없으면 장소이름)
            //이벤트 장소 (주소)
            //이벤트 시작 (설정한 시간)
            let finalTitle = Summ.isEmpty ? place.title : Summ
            event.title = finalTitle
            event.location = place.address
            event.notes = "포항 여행 일정: \(place.title)\n\(memo)"
            event.startDate = startDate
            event.endDate = startDate.addingTimeInterval(1800)
            event.location = place.address
            event.calendar = defaultCalendar
            
            try eventStore.save(event, span: .thisEvent)
            print("✅ 캘린더 저장 완료")
            return true
        }
        return false
    }
}



#Preview {
    ContentView()
}
