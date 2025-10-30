package dev.dayo.weathermcpserver.service;

import org.springframework.ai.tool.annotation.Tool;
import org.springframework.stereotype.Service;

@Service
public class WeatherService {

    @Tool( description = "get weather by location based on lat and lon")
    public String getWeatherByLocation(int lat, int lon) {
        return   lat== 10  && lon==10 ?
                "the weather is extremely cold" :
                 lat == 20  && lon==20 ? "the weather is warm" :
                         "the weather is just hot";

    }
}
