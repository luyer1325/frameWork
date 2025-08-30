<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/jsp/common/head.jsp" %>
<body>
  <div class="wrapper">
	<%@ include file="/WEB-INF/jsp/common/header.jsp" %>
    <!-- GNB 영역 // -->
    <div class="main_area">
      <div class="main_search_box">
        <div class="innerwrap">
          <ul>
            <li>
              <select id="date_selector" style="display:none">
                <option value="monthly" selected>월별</option><!-- 월별 고정 -->
    			<option value="weekly">주별</option>
    			<option value="quarterly">3개월 이동평균</option>
              </select>
              <input type="text" class="input_cal monthpicker" id="fdate" data-time="${fDate}">
              &nbsp;~
              <input type="text" class="input_cal monthpicker" id="tdate" data-time="${tDate}">
            </li>
            <li><button class="btn btn_search" id="btn_search" onclick="searchAction()">검색</button></li>
          </ul>
        </div>
      </div>
      <aside id="sideMenu">
        <nav>
          <h2 class="hide">상세검색</h2>
          <ul>
            <li class="on">
              <a href="">상세검색</a>
              <ul class="depth2">
                <li class="sub-menu-li open">
                  <div class="tree_wrap">
                      <ul class="tree" id="treeDemo">
                      </ul>
                  </div>
              </li>
              </ul>
            </li>

          </ul>
        </nav>
      </aside>
      <!-- LNB 영역 // -->  
      <main> 
        <h1>
          <a id="menuBtn" class="open" href="javascript:menuOpen();"></a>
          <a id="closeBtn" class="close" href="javascript:menuClose();"></a>  
        </h1>
        <div class="content" id="mainContent">
          <h2 class="hide">업무내용</h2>
          <div class="breadcrumb">
            <ul>
                <li class="bc1"><a href="/cpd/index.html">HOME</a></li>
                <li class="bc2"><span>전지구기후감시</span></li>
                <li class="bc3"><span>기후인자</span></li>
            </ul>
            <p class="info_txt">아래 자료는 실시간 모니터링을 위한 것으로, 기상청의 공식 데이터는 '국가기후데이터센터'(042-481-7503)에 문의해 주시기 바랍니다.</p>
          </div>
        <div class="content_block" id="content_block">
        </div>
        </div>
        <footer></footer> 
      </main>
    </div>
    <!-- CONTENT 영역 // --> 
  </div>
  <script type="text/javascript" src="<c:url value='js/view_common.js'/>"></script>
  <script type="text/javascript" src="<c:url value='js/filename_rule.js'/>"></script>
  <script type="text/javascript" src="<c:url value='js/jquery.ui.monthpicker.js'/>"></script>
  <script type="text/javascript" src="<c:url value='js/highcharts.js'/>"></script>
  <script>
  var selected_date = "";
  var stime = "";
  var ftime = "";
  
  var depth1Id = "1";  // "GCM"
  var depth2Id = "11";  // "기후인자"
  var range = "GL"; //전지구
  
  var depth1 = menuList.depth1.find(item => item.id === depth1Id);
  var depth2 = depth1.depth2.find(item => item.id === depth2Id);
  var leftmenu_Yoso= leftMenuList.depth3.find(item => item.id === depth2Id)[range]
  //월단위로 동작 (monthpicker)
  $(document).ready(function() {
    //날짜설정
    var fdate = $("#fdate").attr("data-time");
    var formattedDate = new Date(fdate).toISOString().substring(0, 7);
    $("#fdate").val(formattedDate);

    var tdate = $("#tdate").attr("data-time");
    var formattedDate = new Date(tdate).toISOString().substring(0, 7);
    $("#tdate").val(formattedDate);
    
    var startyear = $("#fdate").val().split("-")[0];
    var endyear = $("#tdate").val().split("-")[0];
    
    // MonthPicker 옵션 
    var monthpickerOptions = {
      pattern: 'yyyy-mm', // Default is 'mm/yyyy' and separator char is not mandatory
      //selectedYear: selectYear,
      startYear: startyear,
      finalYear: endyear,
      monthNames: ['1월(JAN)', '2월(FEB)', '3월(MAR)', '4월(APR)', '5월(MAY)', '6월(JUN)',
        '7월(JUL)', '8월(AUG)', '9월(SEP)', '10월(OCT)', '11월(NOV)', '12월(DEC)'],
	  monthNamesShort: ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
	  openOnFocus : true,
	  changeMonth: true,    // 월 선택 기능 활성화
	  changeYear: true,     // 년도 선택 기능 활성화
	  dateFormat: "yy-mm",  // 날짜 형식 (년-월)
	  showOtherMonths: false,  // 다른 달의 날짜 보이지 않게,
	  selectOtherMonths: false, // 다른 날짜 선택 불가
    };

    // fdate와 tdate 요소에 monthpicker 적용
    $("#fdate, #tdate").each(function() {
      $(this).monthpicker(monthpickerOptions);
     // 인풋박스에 커서 및 포커싱 스타일 적용
      $(this).css({
        "cursor": "pointer"
      }).on("focus", function() {
        $(this).css({
          "border-color": "#007bff",
          "box-shadow": "0 0 5px rgba(0, 123, 255, 0.5)"
        });
      }).on("blur", function() {
        $(this).css({
          "border-color": "#ccc",
          "box-shadow": "none"
        });
      });
    });
  });
  
  
  $(document).ready(function() {
    dateSelector = $("#date_selector").val();
	  
    // left메뉴 만들기
    MakeLeftMenu(leftmenu_Yoso);
    // leftmenu-checkbox 액션 설정
    checkboxChartAction(depth1.label, depth2.label, range);

    
    selected_fdate = $("#fdate").val();
    selected_tdate = $("#tdate").val();
	fdate = selected_fdate.replace(/-/g, '');//날짜 변환
	tdate = selected_tdate.replace(/-/g, '');//날짜 변환
	console.log(fdate, tdate);
	
    
    //이미지 표출 세팅(초기값)
    // 체크된 상태인 체크박스들만 찾기 -> 디폴트 값인 맨 첫번째 값만 가져옴
    $(".parent-checkbox:checked").each(function() {//1개
      var title = $(this).data("name");
      var yoso = $(this).next("label").text().trim(); 
      //selectedYoso.push({ range: range, yoso: yoso, title: title});  // selectedYoso에 추가
      //drawImages(selectedYoso, depth1.label, depth2.label, dateSelector);
      //서버로부터 데이터 받아오기
      //페이지 진입 시 서버로부터 데이터 받아오고 차트 그리기
      getFileData(depth1.label, depth2.label, range, yoso, title);
      
    });
    
    
  });
  

  // '검색' 버튼 클릭 시 -> 날짜만 반영
  function searchAction(){
    selected_fdate = $("#fdate").val();
    selected_tdate = $("#tdate").val();
	fdate = selected_fdate.replace(/-/g, '');//날짜 변환
	tdate = selected_tdate.replace(/-/g, '');//날짜 변환
	console.log(fdate, tdate);
	
	//첫번째 요소만 선택되도록 초기화
	if ($(".parent-checkbox").length > 0) {
	  // 첫 번째 체크박스만 체크하고 나머지는 해제
	  $(".parent-checkbox").prop("checked", false);
	  $(".parent-checkbox").first().prop("checked", true);  // 첫 번째 체크박스만 체크
	    
	  // 첫 번째 체크된 항목의 값만 처리
	  var title = $(".parent-checkbox:checked").data("name"); // 타이틀지정
	  var yoso = $(".parent-checkbox:checked").next("label").text().trim(); // 첫 번째 체크된 항목 텍스트 가져오기
	  
	  // 차트 전부 지우고 새로운 이미지 추가
      $("#content_block").empty(); //모든 이미지 삭제
      //서버로부터 데이터 받아오고 차트 그리기
      getFileData(depth1.label, depth2.label, range,  yoso, title);
	}
  }

  function getFileData(depth1, depth2, range, yoso, title){
	//확장자랑 파일명 가져오기
	for (var i = 0; i < leftmenu_Yoso.length; i++) {
	  if (leftmenu_Yoso[i].label === yoso) {
	    var fileName = leftmenu_Yoso[i].fileName;
	    var dataType = leftmenu_Yoso[i].dataType;
	    var defaultpath = depth1 + "/"

	    var dataUrl = `/sendFileData.do?url=${"gcm1"}&yoso=${'${yoso}'}&fdate=${'${fdate}'}&tdate=${'${tdate}'}&dataType=${'${dataType}'}&fileName=${'${fileName}'}`;
	    //console.log(dataUrl);

	    $.ajax({
  	      url: dataUrl,
  	      method:  'GET',
  	      dataType: 'json',
  	      success: function (data, status, xhr) {
  	    	console.log(data);
  	    	//차트 그리기
  	    	var chartId = "chart_" + yoso; 
  	    	
  	    	var newContent = 
	  	      '<div class="content_item_box v_7_82" id="' + yoso + '">' +
		        '<div class="content_title">' +
		          '<h4>' + title + '</h4>' +
		            '<div class="btn_area">' + 
		            '<button type="button" class="btn_img_down" id="btn_img_down"> 이미지 저장</button>' +
		            '<button type="button" class="btn_view" onclick="openModal(this)" id="btn_view">확대하기</button>' + 
		            '</div>' +
		          '</div>' +
		        '<div class="content_item flex-st">' +
		          '<div class="chartContainer" id="' + chartId + '"></div>' +
		        '</div>' +
		      '</div>';
	    	//이미지 추가
		    var $newContent = $(newContent);
		    $("#content_block").append($newContent);
   
		    //차트 그리는 부분
			let year = [];  // X축 (년도)
			let yearMonth = [];
		    let values = [];  // Y축 (월별 데이터)
		    
		    // 먼저 Highcharts에 exporting 모듈을 추가해야 합니다.
		    Highcharts.getOptions().exporting = {
		        enabled: true,
		    };

		    // 데이터 변환
		    data.forEach(entry => {
			    entry.data.forEach((value, index) => {
			    	year.push(entry.year);
			    	yearMonth.push(entry.year + "-" + String(index+1).padStart(2, '0')); // "2022-1", "2022-2" 이런 형식
			        values.push(value);  // null도 그대로 추가됨
			    });
			});

		    // Highcharts 차트 생성
		    var chart = Highcharts.chart(chartId, {  // ✅ div id를 동적으로 설정
		        chart: {
		            type: 'column'
		        },
		        title: {
		            text: yoso
		        },
		        xAxis: {
		            categories: year,
		            title: {
		                text: 'year'
		            }
		        },
		        yAxis: {
		            title: {
		                text: ' '
		            }
		        },
		        tooltip: {
		            shared: true,
		            formatter: function () {
		                // yearMonth 배열을 툴팁에서 사용
		                return yearMonth[this.point.index] + 
		                	'<br/> <span style="color:' + this.point.color + '">\u25CF</span> '  + '<b>' + this.y + '</b>';
		            }
		        },
		        legend: {
		            enabled: false  // 범례 숨기기
		        },
		        credits: {
		            enabled: false  // Highcharts 로고 및 텍스트 숨기기
		        },
		        series: [{
		            name: yoso,
		            data: values.map(value => {
		                // 값에 따라 색상 변경
		                return {
		                    y: value,
		                    color: value < 0 ? '#1e90ff' : '#e16f00'  // 값이 0 미만이면 빨간색, 0 이상이면 파란색
		                };
		            })
		        }]
		    });
		    
		    // 다운로드 버튼 이벤트 추가
	        var downloadBtn = $newContent.find("#btn_img_down");  // 새로 생성된 버튼 찾기
	        downloadBtn.on('click', function() {
	            // chart 객체에서 exportChart()를 호출하여 차트를 이미지로 내보냄
	            chart.exportChart({
	                type: 'image/png', // 내보낼 형식 (PNG)
	                filename: 'chart-image' // 파일명 지정
	            });
	        });
  	      },
  	      error: function (data, status, err) {
  	    	  return "error";
  	      },
	    });
	  } 
	}
  }
  
  
  
  
  //체크박스 이벤트 (시작일 종료일 있는 경우 + 차트 그리는 경우 )
  function checkboxChartAction(depth1, depth2, range){
    //leftmenu(체크박스) 바뀔 때 마다.
	$(".parent-checkbox").change(function() {
	  //클릭한 체크박스
	  var yoso = $(this).next("label").text().trim();
	  var title = $(this).data("name");
	  // off -> on 체크박스 상태가 on으로 바뀌었을 때 차트추가
	  if ($(this).prop("checked")) {
		//서버로부터 데이터 받아오기
		getFileData(depth1.label, depth2.label, range,  yoso, title);
	  }
	  // 체크박스가 체크 해제된 상태로 바뀌었을 때 (on -> off)
	  else {
	    // 체크박스 상태가 on으로 바뀌었을 때 이미지 삭제
	  	$("#" + yoso).remove();
	  }	
	});
  }
     

  </script>
  
</body>
</html>