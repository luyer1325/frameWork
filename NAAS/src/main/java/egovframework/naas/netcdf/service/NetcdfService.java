package egovframework.naas.netcdf.service;

import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.List;

import ucar.ma2.Array;
import ucar.ma2.DataType;
import ucar.ma2.Index;
import ucar.nc2.NetcdfFileWriter;
import ucar.nc2.write.NetcdfFormatWriter;
import ucar.nc2.NetcdfFile;
import ucar.nc2.NetcdfFiles;
import ucar.nc2.Variable;
import ucar.nc2.dataset.NetcdfDatasets;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import egovframework.naas.lfct.controller.lfctCtr;

@Service
public class NetcdfService {
	
	private static final Logger LOGGER = LoggerFactory.getLogger(lfctCtr.class);
	
	public void NetcdfRead() throws IOException{
		String fileName = "DFS_MEDM_GRD_AUTO_HR03_FS03H.202505280900.nc";
        String filePath = "C:/LJH/Toy-Proeject(framework)/netcdf/testFiles/"; // NetCDF 파일 경로를 지정하세요.
        filePath += fileName;
		File file = new File(filePath);
		Path path = Paths.get(filePath);
		 if (Files.exists(path)) { // 신규 파일명을 기존의 파일명으로 변경
			 System.out.println("올바른 경로");
         }
        try (NetcdfFile ncfile = NetcdfDatasets.openFile(filePath, null)) {
            System.out.println("File successfully opened: " + ncfile.getLocation());

            // Get a list of all variables in the file
            for (Variable var : ncfile.getVariables()) {
                System.out.println("Variable: " + var.getShortName() + ", Type: " + var.getDataType() + ", Shape: " + var.getDimensionsString());
            }

            // Read a specific variable (e.g., "temperature")
            Variable temperatureVar = ncfile.findVariable("temperature");
            if (temperatureVar != null) {
                // Read all data from the variable
                ucar.ma2.Array data = temperatureVar.read();

                // You can access data elements. For example, for a 2D array:
                // int[] shape = data.getShape();
                // for (int i = 0; i < shape[0]; i++) {
                //     for (int j = 0; j < shape[1]; j++) {
                //         float value = data.getFloat(data.getIndex().set(i, j));
                //         System.out.println("Temperature at (" + i + ", " + j + "): " + value);
                //     }
                // }
                System.out.println("\nSuccessfully read data from 'temperature' variable.");
            } else {
                System.out.println("\nVariable 'temperature' not found.");
            }

        } catch (IOException e) {
            e.printStackTrace();
        }
	}
	
	public void NetcdfWrite() {
		String inputFile = "";
		String outputFile = "";
		String urlPath = "";
		try {
			File file = new File(urlPath);
			Path path = Paths.get(urlPath);
//			BufferedReader bf = new BufferedReader();
            if (Files.exists(path)) { // 신규 파일명을 기존의 파일명으로 변경
                Files.copy(path, path, StandardCopyOption.REPLACE_EXISTING);
            }
//            NetcdfFormatWriter writer = NetcdfFormatWriter.
//            NetcdfFileWriter writer = NetcdfFileWriter.openExisting(inputfile)
		}catch(IOException e) {
			LOGGER.debug("IOException : 파일이 존재하지 않거나 읽는 도중 오류가 발생하였습니다.");
		}catch(Exception e) {
			LOGGER.debug("Exception : 알수 없는 오류가 발생했습니다.");
		}
	}
	
	public static boolean writeUpdate(String fileNm,String elemType, String termType,int start, int end, List<float[]> list) throws IOException {
        boolean isSuccess = true;
        String varName = elemType; // 요소명이 NC 파일 var 이름
        String inputfile = fileNm;//filePath + interpolationfilename;
        String outputfile = fileNm+"_new";
        try {
        	/* 시큐리티 추후 추가
            try {
                SecurityUtil.checkIsSafePath(inputfile);
                SecurityUtil.checkIsSafePath(outputfile);
            } catch (KafException e) {
                isSuccess = false;
                log.error("파일 경로가 올바르지 않습니다.");
            }
            */
            Path mainFile = Paths.get(inputfile);
            Path tempFile = Paths.get(outputfile);
            if (Files.exists(mainFile)) { // 신규 파일명을 기존의 파일명으로 변경
                Files.copy(mainFile, tempFile, StandardCopyOption.REPLACE_EXISTING);
            }
        } catch (IOException e) {
//            log.error("파일 로드 중 오류가 발생하였습니다.");
        } catch (Exception e) {
//            log.error("오류가 발생하였습니다.");
        }

        try (NetcdfFileWriter writer = NetcdfFileWriter.openExisting(inputfile)) {
            Variable var = writer.findVariable(varName);
            int[] shapeArr = var.getShape();

            Array varArr = Array.factory(DataType.INT, new int[] { 1, shapeArr[1], shapeArr[2] });
            Index index = varArr.getIndex();

            for (int timeindex = start; timeindex < end; timeindex++) {
                int j = 0;
                float[] data = list.get(timeindex);
                for (int lat = 0; lat < shapeArr[1]; lat++) {
                    for (int lon = 0; lon < shapeArr[2]; lon++) {
                        varArr.setInt(index.set(0, lat, lon), (int) (data[j] * 10));
                        j++;
                    }
                }
                writer.write(var, new int[] { timeindex, 0, 0 }, varArr);
            }
        } catch (IOException e) {
//            log.error("파일 데이터 입력 중 오류가 발생하였습니다.");
        } catch (Exception e) {
//            log.error("데이터 입력 중 오류가 발생하였습니다.");
        }finally{
            Path tempFile = Paths.get(outputfile);
            if(Files.exists(tempFile)) {
                Files.delete(tempFile);
            }
        }
        return isSuccess;
    }
}
