package egovframework.naas.netcdf.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

import egovframework.naas.netcdf.service.NetcdfService;

@Controller
public class NetcdfTestController {
//	private final lfctSrv lfctSrv;

//	@Autowired
//	public lfctCtr(lfctSrv lfctSrv) {
////		this.lfctSrv = lfctSrv;
//	}
	private final NetcdfService netcdfService;
	
	@Autowired
	public NetcdfTestController(NetcdfService netcdfService) {
		this.netcdfService = netcdfService;
	}
	
	@RequestMapping(value = "/nettest.do")
    public String testPage() throws Exception {
        return "net/nettest";
    }
	
	@RequestMapping(value = "/netcdfRead.do")
	public void ReadTest() throws Exception {
		netcdfService.NetcdfRead();
	}
}
