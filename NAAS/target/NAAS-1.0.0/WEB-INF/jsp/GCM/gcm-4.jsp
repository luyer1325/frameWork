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
      <aside id="sideMenu" style="display:none">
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
        <h1 style="display:none">
          <a id="menuBtn" class="open" href="javascript:menuOpen();"></a>
          <a id="closeBtn" class="close" href="javascript:menuClose();"></a>  
        </h1>  
        <div class="content full">
          <h2 class="hide">엘리뇨 라니냐</h2>
          <div class="breadcrumb">
            <ul>
                <li class="bc1"><a href="/cpd/index.html">HOME</a></li>
                <li class="bc2"><span>전지구기후감시</span></li>
                <li class="bc3"><span>엘리뇨 라니냐</span></li>
            </ul>
            <p class="info_txt">아래 자료는 실시간 모니터링을 위한 것으로, 기상청의 공식 데이터는 '국가기후데이터센터'(042-481-7503)에 문의해 주시기 바랍니다.</p>
          </div>
          <div class="detail-tab">
            <ul class="tab_menu" onclick="rangeClick(event)">                
              <li><a href="#" class="tab-link active" data-value="GL" >전지구</a></li>
			  <li><a href="#" class="tab-link" data-value="KOR">한반도</a></li>
			  <li><a href="#" class="tab-link" data-value="PAC">태평양</a></li>
			  <li><a href="#" class="tab-link" data-value="IND">인도양</a></li>
			  <li><a href="#" class="tab-link" data-value="ATL">대서양</a></li>
            </ul>
            <div id="tab-content" class="tab-content active">
              <div id="image-box-container" class="image-box-container">
              </div>
            </div>

          </div>
        </div>
      </main>
    </div>
    <!-- CONTENT 영역 // --> 
  </div>
  <script type="text/javascript" src="<c:url value='js/view_common.js'/>"></script>
  <script type="text/javascript" src="<c:url value='js/filename_rule.js'/>"></script>
  <script>
  var selected_date = "";
  var time = "";
  
  var depth1Id = "1";  // "GCM"
  var depth2Id = "14";  // "기후인자"
  var range = "GL"; //
  
  var depth1 = menuList.depth1.find(item => item.id === depth1Id);
  var depth2 = depth1.depth2.find(item => item.id === depth2Id);
  var leftmenu_Yoso = leftMenuList.depth3.find(item => item.id === depth2Id)[range]
  //페이지 로드시 수행
  $(document).ready(function() {
	//라디오버튼 세팅(초기값 - 월별(고정값))
	dateSelector = $("#date_selector").val();
	$("#" + dateSelector + "_buttons").show();
	$("#" + dateSelector + "_radio_0").prop("checked", true);

	
	//time
    selected_date = $("#datepicker").val(); //default 날짜 값 = (현재 날짜 , ex 2025-02-14)
    time = selected_date.replace(/-/g, ''); //날짜 변환 (ex 20250214)
	//디폴트 이미지 표출 : 전지구이미지 표출
    drawImages_all(leftmenu_Yoso, depth1.label, depth2.label);
        
    //관측 라디오 버튼 클릭 시 (바로 이미지 바뀜)
    $(".date_btn").on("change", function() {
      // 라디오 버튼에서 선택된 값 
      var dateOffset = parseInt($(this).val(), 10);
      var selectedDateObj = new Date(selected_date); // 선택된 날 "2025-02-14"을 Date 객체로 변환
      dateSelector = $("#date_selector").val(); //현재 선택된 주기정보 가져오기
      
      selectedDateObj.setMonth(selectedDateObj.getMonth() + dateOffset); //월
      
      /*
      if (dateSelector =="weekly"){// 날짜 계산 - 주 단위라 *7 해주기.
      	selectedDateObj.setDate(selectedDateObj.getDate() + dateOffset*7); // 해당 월에 offset 더하기/빼기
      } 
      else if (dateSelector =="monthly"){// 날짜 계산 - 월 단위라 그대로
      	selectedDateObj.setMonth(selectedDateObj.getMonth() + dateOffset); // 해당 월에 offset 더하기/빼기
      } 
      else{// 날짜 계산 - 아마도 월 단위라 그대로 할듯. (아직 잘모르겠음.)
      	selectedDateObj.setMonth(selectedDateObj.getMonth() + dateOffset); // 해당 월에 offset 더하기/빼기
      } 
      */
      // 계산된 날짜를 "YYYY-MM-DD" 형식으로 변환
      var calculated_date = selectedDateObj.toISOString().split('T')[0]; // (ex 2025-02-07) 
      time = calculated_date.replace(/-/g, ''); // 날짜 변환 (ex 20250214)
      
      // 업로드 된 이미지 전부 지우고 새로운 이미지 추가
   	  $("#image-box-container").empty(); //현재 이미지 모두 지우기
   	  drawImages_all(leftmenu_Yoso, depth1.label, depth2.label);
    });
    
  });
  
  // '검색' 버튼 클릭 시 -> (일단) 날짜만 반영
  function searchAction(){
    selected_date = $("#datepicker").val();
	time = selected_date.replace(/-/g, '');//날짜 변환
	
	//range GL로 항상 초기화
	$(".tab-link").removeClass("active");
	$(".tab-link[data-value='GL']").addClass("active"); // GL을 active로 설정
	range = $(".tab-link.active").data("value"); 
	
	//라디오버튼 위치 초기화(이번달로)
	$("#" + dateSelector + "_radio_0").prop("checked", true);

	$("#image-box-container").empty(); //그렸던 모든 이미지 삭제
	
 	drawImages_all(leftmenu_Yoso, depth1.label, depth2.label);
  }
  
  //Now버튼 
  function nowAction(){
	var serverTimeStr = $("#datepicker").attr("data-time");
	console.log("serverTimeStr", serverTimeStr);
	selected_date = new Date(serverTimeStr).toISOString().substring(0, 10);
    time = selected_date.replace(/-/g, '');//날짜 변환
    console.log(time);
    $("#datepicker").val(selected_date);
    
	//range GL로 항상 초기화
	$(".tab-link").removeClass("active");
	$(".tab-link[data-value='GL']").addClass("active"); // GL을 active로 설정
	range = $(".tab-link.active").data("value"); 
	
	
	//라디오버튼 위치 초기화(이번달로)
	$("#" + dateSelector + "_radio_0").prop("checked", true);
  	$("#image-box-container").empty(); //그렸던 모든 이미지 삭제
  	drawImages_all(leftmenu_Yoso, depth1.label, depth2.label);
  }
  
  function rangeClick(event) {
    event.preventDefault(); // 기본 동작 방지

    $(".tab-link").removeClass("active"); // 모든 탭에서 active 제거
    $(event.target).addClass("active"); // 클릭한 탭에 active 추가

    range = $(event.target).data("value"); // 선택된 영역 코드 가져오기
    
    $("#image-box-container").empty(); // 기존 이미지 삭제
    drawImages_all(leftmenu_Yoso, depth1.label, depth2.label);
  }
  
  //한번에 여러 이미지(4장) 띄우기
  function drawImages_all(leftmenu_Yoso, depth1, depth2){
	//console.log(time);
	for (let i = 0; i < leftmenu_Yoso.length; i++) {
	  //var newImageSrc = imgPath + depth1 + "/" + depth2 + "/" + range + "/" + leftmenu_Yoso[i].label + "/" + "monthly" + "/" + time + ".png"; // 이미지 경로
  	  var newImageSrc = pathRules.getTotalImagePath(depth1, depth2, range, leftmenu_Yoso[i].label, "monthly", time);
	  var newContent = 
		'<div class="image-box">' +
    	'<div class="image-box-header">' +
    	'<h3>' + leftmenu_Yoso[i].name + '</h3>' + 
    	'<div class="btn_area" id="btn_area">' + 
        '<button type="button" class="btn_img_down" id="btn_img_down_' + i +'">이미지 저장</button>' +
        '<button type="button" class="btn_view" onclick="openModal(this)" id="btn_view_' + i + '">확대하기</button>' + 
        '</div>' +
        '</div>' +
        '<div class="img_area">' + 
        '<img id="contentImage_' + i + '" src="' + newImageSrc + '" onerror="this.onerror=null; this.src=\'./images/img_noimage.png\';" alt="">' +
        '</div>' +
        '</div>';
        // 이미지 추가
  	  $("#image-box-container").append(newContent);
        
  	  // 각 이미지에 대해 다운로드 버튼 설정
      $("#btn_img_down_" + i).on("click", function () {
    	var image = $("#contentImage_" + i); // 이미지 띄우는 요소
        var imageSrc = image.attr("src");  // 이미 로드된 이미지를 가져옴

        // 이미지가 없는 경우
        if (imageSrc === "./images/img_noimage.png") {
          alert("이미지가 존재하지 않습니다.");
        } else {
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
	}
	  
  }
  
  //확대하기 이벤트
  function openModal(button){
	var $button = $(button); // 클릭된 버튼을 jQuery 객체로 변환
	
    var imgSrc = $button.closest(".image-box").find(".img_area img").attr("src"); // 현재 버튼과 같은 묶음 내의 이미지 찾기
    var title = $button.closest(".image-box").find(".image-box-header h3").text(); // 이미지 이름(헤더)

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