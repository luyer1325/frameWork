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
              <select id="date_selector">
                <option value="monthly" selected>월별</option>
    			<option value="weekly">주별</option>
    			<option value="quarterly">3개월 이동평균</option>
              </select>
              <button class="btn primary btn_now" id="btn_now" onclick="nowAction()">
                <div class="icon_reset"></div>NOW
              </button>
              <button type="button" class="btn line btn_date_prev">
                <span class="icon_prev">
                  <em class="blind">이전</em>
                </span>
              </button>
              <input type="text" class="input_cal datepicker" id="datepicker" data-time="${lastDate}">
              <button type="button" class="btn line btn_date_next">
                <span class="icon_next"><em class="blind">다음</em>
                </span>
              </button>
            </li>
            <li class=""><span>영역</span></li>
            <li>
              <select class="w200" id="rangeSelect">
                <option value="GL">전지구</option>
                <option value="NH">북극</option>
                <option value="EA">동아시아</option>
                <option value="KOR">한반도 반구</option>
                <option value="EQ">적도</option>
              </select>
            </li>
            <li><button class="btn btn_search" id="btn_search" onclick="searchAction()">검색</button></li>
            <li>
              <span class="rd_t01">관측</span>
            </li>
            <li>
              <div id="date_buttons">
                <!-- 월별 라디오버튼 -->
				 <div id="monthly_buttons" class="date_buttons" role="radiogroup" style="display:none;">
				 <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="monthly_radio_-12" type="radio" name="date" value="-12">
				     <label for="monthly_radio_-12">-12월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="monthly_radio_-11" type="radio" name="date" value="-11">
				     <label for="monthly_radio_-11">-11월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="monthly_radio_-10" type="radio" name="date" value="-10">
				     <label for="monthly_radio_-10">-10월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="monthly_radio_-9" type="radio" name="date" value="-9">
				     <label for="monthly_radio_-9">-9월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="monthly_radio_-8" type="radio" name="date" value="-8">
				     <label for="monthly_radio_-8">-8월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="monthly_radio_-7" type="radio" name="date" value="-7">
				     <label for="monthly_radio_-7">-7월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="monthly_radio_-6" type="radio" name="date" value="-6">
				     <label for="monthly_radio_-6">-6월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="monthly_radio_-5" type="radio" name="date" value="-5">
				     <label for="monthly_radio_-5">-5월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="monthly_radio_-4" type="radio" name="date" value="-4">
				     <label for="monthly_radio_-4">-4월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="monthly_radio_-3" type="radio" name="date" value="-3">
				     <label for="monthly_radio_-3">-3월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="monthly_radio_-2" type="radio" name="date" value="-2">
				     <label for="monthly_radio_-2">-2월</label>
				 </div>
				 <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="monthly_radio_-1" type="radio" name="date" value="-1">
				     <label for="monthly_radio_-1">-1월</label>
				   </div>
				   <div class="date_radio_btn rd_s02">
				   <input class="date_btn" id="monthly_radio_0" type="radio" name="date" value="0" checked="">
				     <label for="monthly_radio_0">이번달</label>
				   </div>
				   &nbsp;<button type="button" class="btn primary btn_play" id ="monthly_radio_play" onclick="radioPlay()">
				   <span class="icon_play">자동재생</span>
				       </button>   
				 </div>
				 
				 <!-- 주별 라디오버튼 -->
				 <div id="weekly_buttons" class="date_buttons" role="radiogroup" style="display:none;">
				 <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="weekly_radio_-10" type="radio" name="date" value="-10">
				     <label for="weekly_radio_-10">-10주</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="weekly_radio_-9" type="radio" name="date" value="-9">
				     <label for="weekly_radio_-9">-9주</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="weekly_radio_-8" type="radio" name="date" value="-8">
				     <label for="weekly_radio_-8">-8주</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="weekly_radio_-7" type="radio" name="date" value="-7">
				     <label for="weekly_radio_-7">-7주</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="weekly_radio_-6" type="radio" name="date" value="-6">
				     <label for="weekly_radio_-6">-6주</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="weekly_radio_-5" type="radio" name="date" value="-5">
				     <label for="weekly_radio_-5">-5주</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="weekly_radio_-4" type="radio" name="date" value="-4">
				     <label for="weekly_radio_-4">-4주</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="weekly_radio_-3" type="radio" name="date" value="-3">
				     <label for="weekly_radio_-3">-3주</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="weekly_radio_-2" type="radio" name="date" value="-2">
				     <label for="weekly_radio_-2">-2주</label>
				 </div>
				 <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="weekly_radio_-1" type="radio" name="date" value="-1">
				     <label for="weekly_radio_-1">-1주</label>
				   </div>
				   <div class="date_radio_btn rd_s02">
				   <input class="date_btn" id="weekly_radio_0" type="radio" name="date" value="0" checked="">
				     <label for="weekly_radio_0">이번주</label>
				   </div>
				   <div class="date_radio_btn rd_s02">
				   <input class="date_btn" id="weekly_radio_1" type="radio" name="date" value="1">
				     <label for="weekly_radio_1">+1주</label>
				   </div>
				   <div class="date_radio_btn rd_s02">
				   <input class="date_btn" id="weekly_radio_2" type="radio" name="date" value="2">
				     <label for="weekly_radio_2">+2주</label>
				   </div>
				   <div class="date_radio_btn rd_s02">
				   <input class="date_btn" id="weekly_radio_3" type="radio" name="date" value="3">
				     <label for="weekly_radio_3">+3주</label>
				   </div>
				   <div class="date_radio_btn rd_s02">
				   <input class="date_btn" id="weekly_radio_4" type="radio" name="date" value="4">
				     <label for="weekly_radio_4">+4주</label>
				   </div>
				   <div class="date_radio_btn rd_s02">
				   <input class="date_btn" id="weekly_radio_5" type="radio" name="date" value="5">
				     <label for="weekly_radio_5">+5주</label>
				   </div>
				   &nbsp;<button type="button" class="btn primary btn_play" id ="weekly_radio_play" onclick="radioPlay()">
				   <span class="icon_play">자동재생</span>
				       </button>   
				 </div>
				 
				 
				 <!-- 3개월 이동평균 라디오버튼 -->
				 <div id="quarterly_buttons" class="date_buttons" role="radiogroup" style="display:none;">
				 <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="quarterly_radio_-12" type="radio" name="date" value="-12">
				     <label for="quarterly_radio_-12">-12월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="quarterly_radio_-11" type="radio" name="date" value="-11">
				     <label for="quarterly_radio_-11">-11월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="quarterly_radio_-10" type="radio" name="date" value="-10">
				     <label for="quarterly_radio_-10">-10월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="quarterly_radio_-9" type="radio" name="date" value="-9">
				     <label for="quarterly_radio_-9">-9월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="quarterly_radio_-8" type="radio" name="date" value="-8">
				     <label for="quarterly_radio_-8">-8월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="quarterly_radio_-7" type="radio" name="date" value="-7">
				     <label for="quarterly_radio_-7">-7월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="quarterly_radio_-6" type="radio" name="date" value="-6">
				     <label for="quarterly_radio_-6">-6월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="quarterly_radio_-5" type="radio" name="date" value="-5">
				     <label for="quarterly_radio_-5">-5월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="quarterly_radio_-4" type="radio" name="date" value="-4">
				     <label for="quarterly_radio_-4">-4월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="quarterly_radio_-3" type="radio" name="date" value="-3">
				     <label for="quarterly_radio_-3">-3월</label>
				   </div>
				   <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="quarterly_radio_-2" type="radio" name="date" value="-2">
				     <label for="quarterly_radio_-2">-2월</label>
				 </div>
				 <div class="date_radio_btn rd_s01">
				   <input class="date_btn" id="quarterly_radio_-1" type="radio" name="date" value="-1">
				     <label for="quarterly_radio_-1">-1월</label>
				   </div>
				   <div class="date_radio_btn rd_s02">
				   <input class="date_btn" id="quarterly_radio_0" type="radio" name="date" value="0" checked="">
				     <label for="quarterly_radio_0">이번달</label>
				   </div>
				   &nbsp;<button type="button" class="btn primary btn_play" id ="quarterly_radio_play" onclick="radioPlay()">
				   <span class="icon_play">자동재생</span>
				       </button>   
				 </div>
            </div>
          </li>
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
                <li class="bc3"><span>전지구 공간</span></li>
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
  <script>
  //get properties
  var imgPath = "<%= request.getAttribute("imgPath") %>";
  
  var selected_date = "";
  var selectedYoso = [];
  var time = "";
  
  var depth1Id = "1";  // "GCM"
  var depth2Id = "15";  // "기후인자"
  var range = "";
  var dateSelector = "";
  
  var depth1 = menuList.depth1.find(item => item.id === depth1Id);
  var depth2 = depth1.depth2.find(item => item.id === depth2Id);
  var leftmenu_Yoso = [];

  //페이지 로드시 수행
  $(document).ready(function() {
	//라디오버튼 세팅(초기값)
	dateSelector = $("#date_selector").val();
	$("#" + dateSelector + "_buttons").show();
	$("#" + dateSelector + "_radio_0").prop("checked", true);
	
	//leftmenu만들기
	range = $("#rangeSelect").val(); //default 영역 값 
	leftmenu_Yoso = leftMenuList.depth3.find(item => item.id === depth2Id)[range];
	MakeLeftMenu(leftmenu_Yoso); //leftmenu생성
    checkboxAction(depth1.label, depth2.label, range);// leftmenu-checkbox 액션 설정
	
    //date(time)
    selected_date = $("#datepicker").val(); //default 날짜 값 = (현재 날짜 , ex 2025-02-14)
    time = selected_date.replace(/-/g, ''); //날짜 변환 (ex 20250214)

    //이미지 표출 세팅(초기값)
    // 체크된 상태인 체크박스들만 찾기 -> 디폴트 값인 맨 첫번째 값만 가져옴
    $(".parent-checkbox:checked").each(function() {//1개
      var title = $(this).data("name");
      var yoso = $(this).next("label").text().trim(); 
      selectedYoso.push({ range: range, yoso: yoso, title: title});  // selectedYoso에 추가
      drawImages(selectedYoso, depth1.label, depth2.label, dateSelector);
    });

    
    //관측 라디오 버튼 클릭 시 (바로 이미지 바뀜)
    $(".date_btn").on("change", function() {
      // 라디오 버튼에서 선택된 값 
      var dateOffset = parseInt($(this).val(), 10);
      var selectedDateObj = new Date(selected_date); // 선택된 날 "2025-02-14"을 Date 객체로 변환
      dateSelector = $("#date_selector").val(); //현재 선택된 주기정보 가져오기
      
      if (dateSelector =="weekly"){// 날짜 계산 - 주 단위라 *7 해주기.
      	selectedDateObj.setDate(selectedDateObj.getDate() + dateOffset*7); // 해당 월에 offset 더하기/빼기
      } 
      else if (dateSelector =="monthly"){// 날짜 계산 - 월 단위라 그대로
      	selectedDateObj.setMonth(selectedDateObj.getMonth() + dateOffset); // 해당 월에 offset 더하기/빼기
      } 
      else{// 날짜 계산 - 아마도 월 단위라 그대로 할듯. (아직 잘모르겠음.)
      	selectedDateObj.setMonth(selectedDateObj.getMonth() + dateOffset); // 해당 월에 offset 더하기/빼기
      } 
      
      // 계산된 날짜를 "YYYY-MM-DD" 형식으로 변환
      var calculated_date = selectedDateObj.toISOString().split('T')[0]; // (ex 2025-02-07) 
      time = calculated_date.replace(/-/g, ''); // 날짜 변환 (ex 20250214)
      
    // 업로드 된 이미지 전부 지우고 새로운 이미지 추가
   	$("#content_block").empty(); //현재 이미지 모두 지우기
   	drawImages(selectedYoso, depth1.label, depth2.label, dateSelector);
    }); 
  });

  // '검색' 버튼 클릭 시 -> 날짜만 반영
  function searchAction(){
	//라디오버튼 초기값 (이거 꼭 해야하는지 지금 잘모르겟음.)
  	dateSelector = $("#date_selector").val();
  	$("#" + dateSelector + "_radio_0").prop("checked", true);
	
  	// 검색 요소
  	range = $("#rangeSelect").val();//선택된 영역
  	leftmenu_Yoso = leftMenuList.depth3.find(item => item.id === depth2Id)[range];
  	
	//라디오버튼 구성 변경
	$("#monthly_buttons, #weekly_buttons, #quarterly_buttons").hide();
	// 선택한 버튼 그룹만 표시
    $("#" + dateSelector + "_buttons").show();
    $("#" + dateSelector + "_radio_0").prop("checked", true);
    
  	//검색이벤트
  	searchEvent(leftmenu_Yoso, depth1.label, depth2.label, range);
  	
  	//이미지 표출
  	drawImages(selectedYoso, depth1.label, depth2.label, dateSelector);
  }
  
  //Now버튼 
  function nowAction(){
	var serverTimeStr = $("#datepicker").attr("data-time");
	selected_date = new Date(serverTimeStr).toISOString().substring(0, 10);
    time = selected_date.replace(/-/g, '');//날짜 변환
    $("#datepicker").val(selected_date);
    
	//라디오버튼 세팅(초기값)
	$("#monthly_buttons, #weekly_buttons, #quarterly_buttons").hide();
	$("#date_selector option[value='monthly']").prop("selected", true); //monthly가 기본

	dateSelector = $("#date_selector").val();
	$("#" + dateSelector + "_buttons").show();
	$("#" + dateSelector + "_radio_0").prop("checked", true);
	
	
	//검색이벤트
  	searchEvent(leftmenu_Yoso, depth1.label, depth2.label, range);
  	
  	//이미지 표출
  	drawImages(selectedYoso, depth1.label, depth2.label, dateSelector);
  }
  
  
  //검색 이벤트
  function searchEvent(leftmenu_Yoso, depth1, depth2, range, dateSelector){
    selected_date = $("#datepicker").val(); //선택된 날짜
    console.log(selected_date);
	time = selected_date.replace(/-/g, '');//날짜 변환
	
	//leftmenu 재구성
	MakeLeftMenu(leftmenu_Yoso);
	// leftmenu-checkbox 액션 설정
	checkboxAction(depth1, depth2, range);

	selectedYoso=[]; //선택된 요소 초기화
	if ($(".parent-checkbox").length > 0) {
	  // 첫 번째 체크박스만 체크하고 나머지는 해제
	  $(".parent-checkbox").prop("checked", false);
	  $(".parent-checkbox").first().prop("checked", true);  // 첫 번째 체크박스만 체크
	    
	  // 첫 번째 체크된 항목의 값만 처리
	  var title = $(".parent-checkbox:checked").data("name"); // 타이틀지정
	  var yoso = $(".parent-checkbox:checked").next("label").text().trim(); // 첫 번째 체크된 항목 텍스트 가져오기
	  selectedYoso.push({ range: range, yoso: yoso, title: title });  // selectedYoso에 추가
	}

	// 업로드 된 이미지 전부 지우고 새로운 이미지 추가
	$("#content_block").empty(); //모든 이미지 삭제
  }
  
  //selectedYoso에 담긴 이미지 표출
  function drawImages(selectedYoso, depth1, depth2, dateSelector){
	// 선택된 요소 개수만큼 새로운 `content_item_box` 추가
	selectedYoso.forEach(function(src) {
	  //var newImageSrc = imgPath + depth1 + "/" + depth2 + "/" + src.range + "/" + src.yoso + "/" + dateSelector + "/" + time + ".png"; // 이미지 경로
	  var newImageSrc = pathRules.getTotalImagePath(depth1, depth2, range, src.yoso, dateSelector, time);
	  var newContent = 
	    '<div class="content_item_box v_7_82" id="'+ src.yoso + '">' +
        '<div class="content_title">' +
        '<h4>' + src.title + '</h4>' +
        '<div class="btn_area">' + 
            '<button type="button" class="btn_img_down" id="btn_img_down">이미지 저장</button>' +
            '<button type="button" class="btn_view" onclick="openModal(this)" id="btn_view">확대하기</button>' + 
          '</div>' +
        '</div>' +
        '<div class="content_item flex-st">' +
          '<img id="contentImage" src="' + newImageSrc + '" onerror="this.onerror=null; this.src=\'./images/img_noimage.png\';" alt="">' +
        '</div>' +
        '</div>';

      //이미지 추가
      var $newContent = $(newContent);  // jQuery 객체로 변환
      $("#content_block").append($newContent);
    
      //다운로드 버튼 찾기
	  var downloadBtn = $newContent.find("#btn_img_down");
	  //이미지 엘리먼트 찾기
	  var image = $newContent.find("#contentImage");	
	   
	  
      // 이미지가 로드된 후 src 속성 값을 가져옴
      downloadBtn.on('click', function() {
    	var imageSrc = image.attr("src");
        if (imageSrc == "./images/img_noimage.png"){
          alert("이미지가 존재하지 않습니다.");
        }
	    else{
        	// 이미지가 있으면 fetch로 Blob 다운로드
            fetch(imageSrc)
            .then(response => response.blob()) // 이미지를 Blob으로 변환
            .then(blob => {
                var url = URL.createObjectURL(blob); // Blob을 Object URL로 변환
                var downloadLink = $("<a>")
                    .attr("href", url) // Blob URL을 href로 설정
                    //.attr("download", leftmenu_Yoso[i].name + ".png") // 파일명 설정
                    .attr("download", "") // 파일명 설정
                    .get(0); // jQuery 객체를 DOM 객체로 변환
                document.body.appendChild(downloadLink); // 링크를 body에 추가
                downloadLink.click(); // 자동으로 클릭 실행
                document.body.removeChild(downloadLink); // 링크 제거
                URL.revokeObjectURL(url); // 메모리 해제
            })
            .catch(error => {
                console.error("이미지 다운로드 오류:", error);
                alert("이미지 다운로드 중 오류가 발생했습니다.");
            });
	    }
      });
	});
  }

  //확대하기 이벤트
  function openModal(button){
	var $button = $(button); // 클릭된 버튼을 jQuery 객체로 변환
	var imgSrc = $button.closest(".content_title").siblings(".content_item.flex-st").find(".contentImage").attr("src");
	var title = $button.closest(".content_title").find("h4").text();

    if (imgSrc && imgSrc !== "./images/img_noimage.png") {
      $("#modalImage").attr("src", imgSrc);
      $("#modal_title").text(title);
      // 모달을 보이게 하기 위한 스타일 변경
      $("#modal_overlay")
          .css("visibility", "visible")  // visibility를 visible로 설정
          .css("opacity", 1)             // opacity를 1로 설정하여 투명도를 없앰
          .fadeIn(300); // 스르르 열기
    } else {
      alert("이미지가 존재하지 않습니다.");
    }
  }

  </script>
</body>
</html>