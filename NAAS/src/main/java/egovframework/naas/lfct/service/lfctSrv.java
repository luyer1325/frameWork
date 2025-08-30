package egovframework.naas.lfct.service;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;

import org.springframework.stereotype.Service;

import com.google.gson.Gson;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonNull;
import com.google.gson.JsonObject;


@Service
public class lfctSrv {
	
	//디폴트 시작일~ 종료일 찾기.
	public Map<String, String> getNino12(String defaultPath, String num) {
		Map<String, String> map = new HashMap<>();
		// 파일 경로 찾기
		String dataFolderPath = getdefaultPath(num);
		String filePath = defaultPath + dataFolderPath + "NINO12/nina1.anom.data";
        Path path = Paths.get(filePath);

        try (Stream<String> lines = Files.lines(path)){
            // 파일을 한 줄씩 읽어 List<String>에 저장
            //List<String> lines = Files.readAllLines(path);
        	String firstLine = lines.findFirst().orElse(null);

        	if (firstLine != null) {
                // 값이 있으면 처리
                String startYear = firstLine.split("\\s+")[1] + "0101";
                String lastYear = firstLine.split("\\s+")[2] + "1201";
                
                // "yyyyMMdd" 형식의 문자열을 ZonedDateTime으로 변환
                DateTimeFormatter inputFormatter = DateTimeFormatter.ofPattern("yyyyMMdd");
                LocalDate fdate = LocalDate.parse(startYear, inputFormatter);
                LocalDate tdate = LocalDate.parse(lastYear, inputFormatter);
                
                //ZonedDateTime zonedDateTime = date.atStartOfDay(ZoneId.systemDefault());
                ZonedDateTime zonedDatefTime = fdate.atStartOfDay(ZoneId.of("Asia/Seoul")).plusHours(9); //UTC ->KST
                ZonedDateTime zonedDatetTime = tdate.atStartOfDay(ZoneId.of("Asia/Seoul")).plusHours(9); //UTC ->KST
                
                // ZonedDateTime을 원하는 형식으로 포맷팅하여 String으로 변환
                DateTimeFormatter outputFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm:ss");
                String formattedfDate = zonedDatefTime.format(outputFormatter);
                String formattedtDate = zonedDatetTime.format(outputFormatter);
                
                map.put("fDate", formattedfDate); // 첫 번째 값
                map.put("tDate", formattedtDate); // 두 번째 값
                return map;

            }
        	else {
        		map.put("error", "파일이 비어있음.");
                return map;
        	}

        } catch (IOException e) {
            e.printStackTrace();
            map.put("error", "파일을 읽는 중 오류 발생: " + e.getMessage());
            return map;
        }
	}
	

	public String getdefaultPath (String num) {
        Map<String, String> map = new HashMap<>();
        map.put("gcm1", "GCM/기후인자/GL/");
        map.put("gcm2", "GCM/북극해빙/NH/SEA_ICE_CONCENTRATION_T/daily/");
        map.put("gcm3", "GCM/북극진동/NH/SEA_ICE_CONCENTRATION_T/daily/");
        map.put("gcm4", "GCM/엘리뇨라니냐/GL/EQUATORIAL_TEMP_ANOM/monthly/");
        map.put("gcm5", "GCM/전지구공간/GL/SLP/monthly/");
        map.put("gcm6", "GCM/전지구시계열/KOR/solar radiation/");
        
        map.put("gcpm1", "GCM/기후인자/GL/NINO3/");
        map.put("gcpm2", "GCM/북극해빙/NH/SEA_ICE_CONCENTRATION_T/daily/");
        map.put("gcpm3", "GCM/북극진동/NH/SEA_ICE_CONCENTRATION_T/daily/");
        
        map.put("dpm1", "GCM/기후인자/GL/NINO3/");
        map.put("dpm2", "GCM/북극해빙/NH/SEA_ICE_CONCENTRATION_T/daily/");
        map.put("dpm3", "GCM/북극진동/NH/SEA_ICE_CONCENTRATION_T/daily/");

        
        return map.getOrDefault(num, "Key not found");
	}
	
	
	//파일에서 데이터 추출
	public String sendFileData(String dataPath, String dataType, String fdate, String tdate) {
		
        Path path = Paths.get(dataPath);// 파일 경로 
        if ("data".equals(dataType)) {
	        try {
	            // 파일을 한 줄씩 읽어 List<String>에 저장
	            List<String> lines = Files.readAllLines(path);
	            List<String> trimmedLines = lines.subList(1, lines.size() - 3);
	            String nullValue = lines.get(lines.size() - 3).split("\\s+")[1];
	            // 데이터를 json모양으로 변환
	            JsonArray json = dataToJson(trimmedLines);
	            String filteredJson = jsonFilter(json, nullValue, fdate, tdate);
	            return filteredJson;
	            //return filteredJson;
	        } catch (IOException e) {
	            e.printStackTrace();
	            return "에러1";
	        }
        }
        return "에러2";

        //다른 파일형태일경우 아래에 else if로 추가로 작성
	}
	
	public JsonArray dataToJson(List<String> trimmedLines) {
		JsonArray json = new JsonArray();
		
		for (String line : trimmedLines) {
			String[] tokens = line.split("\\s+");
			
			//year에 공백 들어가는지 확인
			String year = (tokens[0].length() <= 4) ? tokens[1] : tokens[0];
	
			// 나머지 값들은 data로 배열로 만듦
			JsonArray dataList = new JsonArray();
            for (int i = (tokens[0].length() <= 4 ? 2 : 1); i < tokens.length; i++) {
                dataList.add(Double.parseDouble(tokens[i]));
            }

            // JSONObject에 name과 data 추가
            JsonObject seriesObject = new JsonObject();
            seriesObject.addProperty("year", year);  // "name"은 년도
            seriesObject.add("data", dataList); // "data"는 월별 값들

            // seriesObject를 seriesArray에 추가
            json.add(seriesObject);
		}
		return json;
	}
	
	public String jsonFilter(JsonArray json, String nullValue, String fdate, String tdate) {
		JsonArray filteredData = new JsonArray();
		int fdateYear =  Integer.parseInt(fdate) / 100;
		int fdateMonth =  Integer.parseInt(fdate) % 100;
		
		int tdateYear =  Integer.parseInt(tdate) / 100;
		int tdateMonth =  Integer.parseInt(tdate) % 100;
		
		// fdate와 tdate 범위에 맞는 데이터를 필터링
        for (int i = 0; i < json.size(); i++) {
            JsonObject yearData = json.get(i).getAsJsonObject();
            int year = yearData.get("year").getAsInt();

            // year가 fdate와 tdate 범위에 포함되는지 체크.
            
            if (year > fdateYear && year < tdateYear) {
                // 범위 내 year일 경우 그대로 추가
                filteredData.add(yearData);
            } else if (year == fdateYear) {
                // fdate의 year이면, fdate의 월 이후 데이터만 추가
                JsonObject filteredYearData = new JsonObject();
                filteredYearData.addProperty("year", Integer.toString(year));
                
                //일단 null로 채우기
                // 12개의 null 값으로 가득 채운 JsonArray 생성
                JsonArray fdateArray = new JsonArray();
                for (int j = 0; j < 12; j++) {
                	fdateArray.add(JsonNull.INSTANCE);  // 각 월을 null로 채운다
                }
                
                JsonArray yearDataArray = yearData.get("data").getAsJsonArray();
                // fdateMonth - 1부터 12월까지 데이터만 가져와서 채운다
                for (int j = fdateMonth - 1; j < 12; j++) {
                	fdateArray.set(j, yearDataArray.get(j));  // 해당 월에 실제 데이터를 덮어쓴다
                }
                filteredYearData.add("data", fdateArray);
                filteredData.add(filteredYearData);
            } else if (year == tdateYear) {
                // tdate의 year이면, tdate의 월까지만 추가
            	JsonObject filteredYearData = new JsonObject();
                filteredYearData.addProperty("year",  Integer.toString(year));
                
                //일단 null로 채우기
                // 12개의 null 값으로 가득 채운 JsonArray 생성
                JsonArray tdateArray = new JsonArray();
                for (int j = 0; j < 12; j++) {
                	tdateArray.add(JsonNull.INSTANCE);  // 각 월을 null로 채운다
                }
                
                JsonArray yearDataArray = yearData.get("data").getAsJsonArray();
                // fdateMonth - 1부터 12월까지 데이터만 가져와서 채운다
                for (int j = 0 ; j <= tdateMonth -1; j++) {
                	tdateArray.set(j, yearDataArray.get(j));  // 해당 월에 실제 데이터를 덮어쓴다
                }
                filteredYearData.add("data", tdateArray);
                filteredData.add(filteredYearData);
            }
        }
        
		//null처리
        // 마지막 단계에서 -99.99를 null로 처리
        for (JsonElement element : filteredData) {
            JsonObject yearData = element.getAsJsonObject();
            JsonArray data = yearData.getAsJsonArray("data");

            for (int j = 0; j < data.size(); j++) {
                JsonElement dataElement = data.get(j);
                if (dataElement.isJsonPrimitive() && dataElement.getAsDouble() == Double.parseDouble(nullValue)) {
                    data.set(j, JsonNull.INSTANCE);  // nullValue를 null로 변경
                }
            }
        }
        Gson gson = new Gson();
        return gson.toJson(filteredData);
	}

}
