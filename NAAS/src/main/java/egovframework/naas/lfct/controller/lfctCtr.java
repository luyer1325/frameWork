package egovframework.naas.lfct.controller;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Map;
import java.util.stream.Stream;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import egovframework.naas.lfct.service.lfctSrv;
import egovframework.rte.fdl.property.EgovPropertyService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@Controller
public class lfctCtr {
	
	private final lfctSrv lfctSrv;

	@Autowired
	public lfctCtr(lfctSrv lfctSrv) {
		this.lfctSrv = lfctSrv;
	}
	
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;
	private static final Logger LOGGER = LoggerFactory.getLogger(lfctCtr.class);
	
	@RequestMapping(value = "/main.do")
    public String mainPage() throws Exception {
		String serverChk = propertiesService.getString("severChk");
        LOGGER.debug("!!!!!!!!!!:::property_imgPath!!!!:"+ propertiesService.getString("imgPath"+serverChk));	
        return "main";
    }
	 

	
	// GCM 전지구 기후감시
	@RequestMapping(value = "/GCM-1.do")
	public String gcm1ViewController(Model model) {
		String serverChk = propertiesService.getString("severChk");
		LOGGER.debug("!!!!!!!!!!:::gcm1ViewController_imgPath!!!!:"+ propertiesService.getString("imgPath"+serverChk));	
		//model.addAttribute("serverTime", getServerTime());
		model.addAttribute("imgPath",propertiesService.getString("imgPath"+serverChk));
		
		//초기 표출할 데이터
		Map<String, String> map = lfctSrv.getNino12(propertiesService.getString("dataPath"+serverChk), "gcm1");
		if (map.get("error") != null) {
			return "common/error";
		}
		else {
			model.addAttribute("fDate", (String) map.get("fDate"));
			model.addAttribute("tDate", (String) map.get("tDate"));
			return "GCM/gcm-1";
		}
	}
	
	@RequestMapping(value = "/GCM-2.do")
	public String gcm2ViewController(Model model) {
		//model.addAttribute("serverTime", getServerTime());		
		String serverChk = propertiesService.getString("severChk");
		model.addAttribute("imgPath",propertiesService.getString("imgPath"+serverChk));
		
		//초기 경로
		String defaultPath = lfctSrv.getdefaultPath("gcm2");
		String lastDateString = ReadFileInDirectory(defaultPath);
		model.addAttribute("lastDate", lastDateString);
		
		return "GCM/gcm-2";
	}
	
	@RequestMapping(value = "/GCM-3.do")
	public String gcm3ViewController(Model model) {
		//model.addAttribute("serverTime", getServerTime());
		String serverChk = propertiesService.getString("severChk");
		model.addAttribute("imgPath",propertiesService.getString("imgPath"+serverChk));
		
		//초기 경로
		String defaultPath = lfctSrv.getdefaultPath("gcm3");
		String lastDateString = ReadFileInDirectory(defaultPath);
		model.addAttribute("lastDate", lastDateString);
		
		return "GCM/gcm-3";
	}
	
	@RequestMapping(value = "/GCM-4.do")
	public String gcm4ViewController(Model model) {
		//model.addAttribute("serverTime", getServerTime());
		String serverChk = propertiesService.getString("severChk");
		model.addAttribute("imgPath",propertiesService.getString("imgPath"+serverChk));
		
		//초기 경로
		String defaultPath = lfctSrv.getdefaultPath("gcm4");
		String lastDateString = ReadFileInDirectory(defaultPath);
		model.addAttribute("lastDate", lastDateString);
		
		return "GCM/gcm-4";
	}
	
	@RequestMapping(value = "/GCM-5.do")
	public String gcm5ViewController(Model model) {
		//model.addAttribute("serverTime", getServerTime());
		String serverChk = propertiesService.getString("severChk");
		model.addAttribute("imgPath",propertiesService.getString("imgPath"+serverChk));
		
		//초기 경로
		String defaultPath = lfctSrv.getdefaultPath("gcm5");
		String lastDateString = ReadFileInDirectory(defaultPath);
		model.addAttribute("lastDate", lastDateString);
		
		return "GCM/gcm-5";
	}
	@RequestMapping(value = "/GCM-6.do")
	public String gcm6ViewController(Model model) {
		//model.addAttribute("serverTime", getServerTime());
		String serverChk = propertiesService.getString("severChk");
		model.addAttribute("imgPath",propertiesService.getString("imgPath"+serverChk));
		
		//초기 경로
		String defaultPath = lfctSrv.getdefaultPath("gcm6");
		String lastDateString = ReadFileInDirectory(defaultPath);
		model.addAttribute("lastDate", lastDateString);
		
		return "GCM/gcm-6";
	}
	
	// GCPM 전지구 기후예측 모델
	@RequestMapping(value = "/GCPM-1.do")
	public String gcpm1ViewController(Model model) {
		//model.addAttribute("serverTime", getServerTime());
		String serverChk = propertiesService.getString("severChk");
		model.addAttribute("imgPath",propertiesService.getString("imgPath"+serverChk));
		
		//초기 경로
		String defaultPath = lfctSrv.getdefaultPath("gcpm1");
		String lastDateString = ReadFileInDirectory(defaultPath);
		model.addAttribute("lastDate", lastDateString);
		
		return "GCPM/gcpm-1";
	}
	
	@RequestMapping(value = "/GCPM-2.do")
	public String gcpm2ViewController(Model model) {
		//model.addAttribute("serverTime", getServerTime());
		String serverChk = propertiesService.getString("severChk");
		model.addAttribute("imgPath",propertiesService.getString("imgPath"+serverChk));
		
		//초기 경로
		String defaultPath = lfctSrv.getdefaultPath("gcpm2");
		String lastDateString = ReadFileInDirectory(defaultPath);
		model.addAttribute("lastDate", lastDateString);
		
		return "GCPM/gcpm-2";
	}
	
	@RequestMapping(value = "/GCPM-3.do")
	public String gcpm3ViewController(Model model) {
		//model.addAttribute("serverTime", getServerTime());
		String serverChk = propertiesService.getString("severChk");
		model.addAttribute("imgPath",propertiesService.getString("imgPath"+serverChk));
		
		//초기 경로
		String defaultPath = lfctSrv.getdefaultPath("gcpm3");
		String lastDateString = ReadFileInDirectory(defaultPath);
		model.addAttribute("lastDate", lastDateString);
		
		return "GCPM/gcpm-3";
	}
	
	@RequestMapping(value = "/GCPM-moa.do")
	public String gcpmMoaViewController(Model model) {
		//model.addAttribute("serverTime", getServerTime());
		String serverChk = propertiesService.getString("severChk");
		model.addAttribute("imgPath",propertiesService.getString("imgPath"+serverChk));
		
		//초기 경로
		String defaultPath = lfctSrv.getdefaultPath("gcpm1");
		String lastDateString = ReadFileInDirectory(defaultPath);
		model.addAttribute("lastDate", lastDateString);
		
		return "GCPM/gcpm-moa";
	}
	
	
	// DPW 상세예측모델
	@RequestMapping(value = "/DPM-1.do")
	public String dpm1ViewController(Model model) {
		//model.addAttribute("serverTime", getServerTime());
		String serverChk = propertiesService.getString("severChk");
		model.addAttribute("imgPath",propertiesService.getString("imgPath"+serverChk));
		
		//초기 경로
		String defaultPath = lfctSrv.getdefaultPath("dpm1");
		String lastDateString = ReadFileInDirectory(defaultPath);
		model.addAttribute("lastDate", lastDateString);
		
		return "DPM/dpm-1";
	}
	
	@RequestMapping(value = "/DPM-2.do")
	public String dpm2ViewController(Model model) {
		//model.addAttribute("serverTime", getServerTime());
		String serverChk = propertiesService.getString("severChk");
		model.addAttribute("imgPath",propertiesService.getString("imgPath"+serverChk));
		
		//초기 경로
		String defaultPath = lfctSrv.getdefaultPath("dpm2");
		String lastDateString = ReadFileInDirectory(defaultPath);
		model.addAttribute("lastDate", lastDateString);
		
		return "DPM/dpm-2";
	}
	
	@RequestMapping(value = "/DPM-3.do")
	public String dpm3ViewController(Model model) {
		//model.addAttribute("serverTime", getServerTime());
		String serverChk = propertiesService.getString("severChk");
		model.addAttribute("imgPath",propertiesService.getString("imgPath"+serverChk));
		
		//초기 경로
		String defaultPath = lfctSrv.getdefaultPath("dpm3");
		String lastDateString = ReadFileInDirectory(defaultPath);
		model.addAttribute("lastDate", lastDateString);
		
		return "DPM/dpm-3";
	}
	
	
	//  DATA 폴더안의 해당 메뉴폴더중 제일 최근 파일 찾기. (각 조회화면의 처음 선택 날짜, 시간을 select 하기위함.)
	// 디폴트 값사용
	String comp = "";
	String fileVal = "";
	
	public String ReadFileInDirectory(String readPath) {
		String serverChk = propertiesService.getString("severChk");
		String imgPath = propertiesService.getString("dataPath"+serverChk);
		
		//LOGGER.debug("!!!!!!!!!!:::ReadFileInDirectory - imgPath!!!!:"+ imgPath);
		//String dataFolderPath = context.getRealPath("/DATA/"+readPath);
		String dataFolderPath = imgPath+readPath;
        // DATA 폴더 경로를 Path 객체로 변환합니다.
        Path folderPath = Paths.get(dataFolderPath);

		try (Stream<Path> paths = Files.walk(folderPath)) {
            paths.forEach(path -> {
                if (Files.isDirectory(path)) {
                    System.out.println("Directory: " + path.toString());
                } else {
					String fileName = path.getFileName().toString();
					if (fileName.endsWith(".png")) {
						String[] fileSplit = fileName.split("_");
						if (fileSplit.length >= 3) { // 파일 이름의 구조에 따라 조건 확인
							String timePart = fileSplit[fileSplit.length - 1].replace(".png", ""); // 시간 부분 추출
							// System.out.println("Time Part: " + timePart);

							// 비교 문자열로 사용
							fileVal = timePart;
						}
					}
                }
            });
        } catch (IOException e) {
            e.printStackTrace();
        }
		
		// "yyyyMMdd" 형식의 문자열을 ZonedDateTime으로 변환
        DateTimeFormatter inputFormatter = DateTimeFormatter.ofPattern("yyyyMMdd");
        LocalDate date = LocalDate.parse(fileVal, inputFormatter);
        
        //ZonedDateTime zonedDateTime = date.atStartOfDay(ZoneId.systemDefault());
        ZonedDateTime zonedDateTime = date.atStartOfDay(ZoneId.of("Asia/Seoul")).plusHours(9); //UTC ->KST
        
        // ZonedDateTime을 원하는 형식으로 포맷팅하여 String으로 변환
        DateTimeFormatter outputFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm:ss");
        String formattedDate = zonedDateTime.format(outputFormatter);
        
        return formattedDate;
	}
	
	
	@RequestMapping(value = "/sendFileData.do")
	@ResponseBody
	public String sendFileData( 
			@RequestParam String url,
			@RequestParam String yoso,
			@RequestParam String fdate,
			@RequestParam String tdate,
			@RequestParam String dataType,
			@RequestParam String fileName) {

		String serverChk = propertiesService.getString("severChk");
		String imgPath = propertiesService.getString("dataPath"+serverChk);
		
		String dataFolderPath = lfctSrv.getdefaultPath(url);
		dataFolderPath = imgPath+dataFolderPath; //ex gcm1 : 데이터폴더/GCM/기후인자/GL/
		String filePath = dataFolderPath + yoso + "/" + fileName;
		
		String data = lfctSrv.sendFileData(filePath, dataType, fdate, tdate);
		System.out.println("data:" + data);
		return data;
	}


	/*
	// 서버 시간 가져오기 메서드
    private String getServerTime() {
    	return ZonedDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm:ss"));
        //return ZonedDateTime.now().format(DateTi
         * meFormatter.ISO_ZONED_DATE_TIME);
    }*/

}
