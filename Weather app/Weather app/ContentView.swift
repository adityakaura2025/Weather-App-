//
//  ContentView.swift
//  Weather app
//
//  Created by Aditya Kaura on 26/05/26.
//

import SwiftUI

struct ContentView: View {
    @State private var isnight = false
    var body: some View {
        ZStack {
            BackgroundView(
                topColor: isnight ? .black : .blue,
                bottomColor: .lightBlue
            )
            VStack{
                CityTextview(cityName:"Raikot, Ldh")
                VStack (spacing:2) {
                    Image(systemName: isnight ? "moon.stars.fill" : "cloud.sun.fill")
                        .renderingMode(.original)
                        .resizable()
                        .aspectRatio(contentMode:.fit)
                        .frame(width: 210, height: 210)
                    Text(isnight ? "25°" : "32°")
                        .font(.system(size: 70))
                        .fontWeight(.medium)
                        .foregroundColor(.white)
                        .padding(9)
                }
                .padding(.bottom,45)
                HStack{
                    WeatherDayView(DayofWeek: "TUE",
                                   ImgName: "sun.max.fill",
                                   temp: 44)
                    WeatherDayView(DayofWeek: "WED",
                                   ImgName: "cloud.sun.bolt.fill",
                                   temp: 35)
                    WeatherDayView(DayofWeek: "THU",
                                   ImgName: "cloud.sun.rain.fill",
                                   temp: 33)
                    WeatherDayView(DayofWeek: "FRI",
                                   ImgName: "cloud.sun.fill",
                                   temp: 41)
                }
                Spacer()
                Button("Change Day Time"){
                    isnight.toggle()
                }
                .frame(width: 280, height: 50)
                    .background(Color.white)
                    .foregroundColor(.blue)
                    .cornerRadius(10)
                    .font(.system(size: 23))
                    .fontWeight(.bold)
                
                Spacer()
            }
}
        }
    }

#Preview {
    ContentView()
}

struct WeatherDayView: View {
    var DayofWeek: String
    var ImgName: String
    var temp: Int
    var body: some View
    {
        VStack{
            Text(DayofWeek)
                .font(.system(size: 25))
                .fontWeight(.medium)
                .foregroundColor(.white)
            Image(systemName: ImgName)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 50, height: 50)
            Text("\(temp)°")
                .font(.system(size: 35))
                .fontWeight(.medium)
                .foregroundColor(.white)
                .padding(2)
            
        }
    }
}

struct BackgroundView: View {
    var topColor: Color
    var bottomColor: Color
    var body: some View
    {
        LinearGradient(gradient: Gradient(colors: [topColor, bottomColor]), startPoint:.topLeading,
            endPoint:.bottomTrailing)
            .ignoresSafeArea()
    }
}
struct CityTextview: View{
var cityName: String
    var body: some View {
        Text(cityName)
            .font(.system(size:45))
            .fontWeight(.medium)
            .foregroundColor(.white)
            .padding(25)
    }
}
