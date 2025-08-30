<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
<%@ taglib prefix="form"   uri="http://www.springframework.org/tags/form" %>
<html lang="ko">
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
              <button class="btn primary btn_now">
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
                <option value="KOR">한반도 반구</option>
              </select>
            </li>
            <li><button class="btn btn_search">검색</button></li>
            <li>
              <span class="rd_t01">관측</span>
            </li>
            <li>
              <div id="date_buttons">
                <div class="date_buttons" role="radiogroup">
                <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-12" type="radio" name="date" value="-12">
                    <label for="radio_-12">-12월</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-11" type="radio" name="date" value="-11">
                    <label for="radio_-11">-11월</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-10" type="radio" name="date" value="-10">
                    <label for="radio_-10">-10월</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-9" type="radio" name="date" value="-9">
                    <label for="radio_-9">-9월</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-8" type="radio" name="date" value="-8">
                    <label for="radio_-8">-8월</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-7" type="radio" name="date" value="-7">
                    <label for="radio_-7">-7월</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-6" type="radio" name="date" value="-6">
                    <label for="radio_-6">-6월</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-5" type="radio" name="date" value="-5">
                    <label for="radio_-5">-5월</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-4" type="radio" name="date" value="-4">
                    <label for="radio_-4">-4월</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-3" type="radio" name="date" value="-3">
                    <label for="radio_-3">-3월</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-2" type="radio" name="date" value="-2">
                    <label for="radio_-2">-2월</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-1" type="radio" name="date" value="-1">
                    <label for="radio_-1">-1월</label>
                  </div>
                  <div class="date_radio_btn rd_s02">
                  <input class="date_btn" id="radio_0" type="radio" name="date" value="0" checked="">
                    <label for="radio_0">이번달</label>
                  </div>
                  &nbsp;<button type="button" class="btn primary btn_play">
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
                <li class="bc3"><span>전지구 시계열</span></li>
            </ul>
            <p class="info_txt">아래 자료는 실시간 모니터링을 위한 것으로, 기상청의 공식 데이터는 '국가기후데이터센터'(042-481-7503)에 문의해 주시기 바랍니다.</p>
          </div>
        <div class="content_block">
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
  var selected_date = "";
  var selectedYoso = [];
  var time = "";
  
  var depth1Id = "1";  // "GCM"
  var depth2Id = "16";  // "기후인자"
  var range = "";
  
  var depth1 = menuList.depth1.find(item => item.id === depth1Id);
  var depth2 = depth1.depth2.find(item => item.id === depth2Id);
  var leftmenu_Yoso = [];
  
  //페이지 로드시 수행
  $(document).ready(function() {
	range = $("#rangeSelect").val(); //default 영역 값 
	leftmenu_Yoso = leftMenuList.depth3.find(item => item.id === depth2Id)[range];
		
	MakeLeftMenu(leftmenu_Yoso);
	// leftmenu-checkbox 액션 설정
    checkboxAction(depth1.label, depth2.label, range);
		
    //time
    selected_date = $("#datepicker").val(); //default 날짜 값 = (현재 날짜 , ex 2025-02-14)
    time = selected_date.replace(/-/g, ''); //날짜 변환 (ex 20250214)

    // 페이지 진입시 이미지 로드
    loadImage(depth1.label, depth2.label, range);
  });
  
  // '검색' 버튼 클릭 시 -> 날짜만 반영
  $(".btn_search").on("click", function() {
	range = $("#rangeSelect").val();//선택된 영역
  	leftmenu_Yoso = leftMenuList.depth3.find(item => item.id === depth2Id)[range];
	
  	searchEvent(leftmenu_Yoso, depth1.label, depth2.label, range);
    //라디오버튼 초기값
  	$(".date_btn#radio_0").prop('checked', true); // '이번주'로 리셋
  	drawImages(selectedYoso, depth1.label, depth2.label);
  });

  //관측 라디오 버튼 클릭 시 (바로 이미지 바뀜)
  $(".date_btn").on("change", function() {
      // 현재 선택되어있는 날짜 
      time = selected_date.replace(/-/g, ''); //날짜 변환
      // 라디오 버튼에서 선택된 값 
      var dateOffset = parseInt($(this).val(), 10);
   // 날짜 계산 - 월 단위라 단위라 Month 단위로 뺴주기
      var selectedDateObj = new Date(selected_date); // "2025-02-14"을 Date 객체로 변환
      selectedDateObj.setMonth(selectedDateObj.getMonth() + dateOffset); // 해당 월에 offset 더하기/빼기

      // 계산된 날짜를 "YYYY-MM-DD" 형식으로 변환
      var calculated_date = selectedDateObj.toISOString().split('T')[0]; // (ex 2025-02-07) 
      time = calculated_date.replace(/-/g, ''); // 날짜 변환 (ex 20250214)
      // 업로드 된 이미지 전부 지우고 새로운 이미지 추가
	  $(".content_block").empty();
	  drawImages(selectedYoso, depth1.label, depth2.label);
  });
  
  
  //검색 버튼 액션(이벤트)
  function searchEvent(leftmenu_Yoso, depth1, depth2, range){
    selected_date = $("#datepicker").val() || $("#datepicker_month").val(); //선택된 날짜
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
	  var newImageSrc = imgPath + depth1 + "/" + depth2 + "/" + src.range + "/" + src.yoso + "/" + dateSelector + "/" + time + ".png"; // 이미지 경로

	  var newContent = 
	    '<div class="content_item_box v_7_82" id="'+ src.yoso + '">' +
        '<div class="content_title">' +
        '<h4>' + src.title + '</h4>' +
        '<div class="btn_area">' + 
            '<button type="button" class="btn_img_down">이미지 저장</button>' +
            '<button type="button" class="btn_view" onclick="openModal(this)">확대하기</button>' + 
          '</div>' +
        '</div>' +
        '<div class="content_item flex-st">' +
          '<img class="contentImage" src="' + newImageSrc + '" onerror="this.onerror=null; this.src=\'./images/img_noimage.png\';" alt="">' +
        '</div>' +
        '</div>';

      //이미지 추가
      var $newElement = $(newContent);
      $("#content_block").append($newElement);
    
      //다운로드 버튼 찾기
	  var $downloadBtn = $newElement.find(".btn_img_down");
	  //이미지 엘리먼트 찾기
	  var $image = $newElement.find(".contentImage");	
	
      // 이미지가 로드된 후 src 속성 값을 가져옴
      $image.on('load', function() {
        var imageSrc = $image.attr("src");      
        if (imageSrc == "./images/img_noimage.png"){
      	  $downloadBtn.on("click", function() {
          alert("이미지가 존재하지 않습니다.");});
        }
	    else{
	  	  $downloadBtn.wrap(`<a href="${newImageSrc}" download></a>`);
	    }
      });
	});
  }
  
  </script>
</body>
</html>