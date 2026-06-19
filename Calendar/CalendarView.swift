//
//  CalendarView.swift
//  Tripminji
//
//  Created by 지지 on 4/13/26.
//

import SwiftUI
import SwiftData
import EventKit
import EventKitUI
import Combine


struct CalendarView: View {
    //변수선언자리
    
    //장소 저장
    @EnvironmentObject var store: TripStore
    
    @State private var startDate = Date()
    @State private var endDate = Date()
    @State private var selectingStart = true
    @State private var Summ: String = ""
    
    var body: some View {
        
        VStack {
            
//            let place = store.selectedPlace
//            Text(place.title)
//            Text(place.address)
//            
          
            
            HStack{
                
                Button{
                }label: {
                    Image(systemName: "lessthan")
                    //Text("<")
                }
                
                Spacer()
            }
            
            Text("일정 등록")
                .font(.title)
                .fontWeight(.bold)
            
            HStack { //이벤트 제목
                Text("이벤트 제목")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Spacer()

            }.padding(.top, 10)
            
            //제목설정
            TextField("이벤트 제목을 입력하세요", text: $Summ)
                .font(.headline)
                .padding()
                .background(Color(.systemGray6))
                .clipShape(Capsule())
                .padding(.bottom, 15)
            
            //장소
            HStack { //장소 제목
                Text("장소")
                    .font(.title2)
                    .fontWeight(.bold)
            
                Spacer()

            }.padding(.top, 10)
            
            //장소 받아와야함.
            
            
            
            
            Spacer()
        }.padding(30)
        
        
        
        
    }
}

#Preview {
    CalendarView()
        .environmentObject(TripStore())
}
