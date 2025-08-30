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
              <!-- 년 월 조회로 바꿔야함 -->
              <input type="text" class="input_cal datepicker" id="datepicker" data-time="${serverTime}">
              <button type="button" class="btn line btn_date_next">
                <span class="icon_next"><em class="blind">다음</em>
                </span>
              </button>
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
        <div class="content full" id="mainContent">
          <h2 class="hide">업무내용</h2>
          <div class="breadcrumb">
            <ul>
                <li class="bc1"><a href="/cpd/index.html">HOME</a></li>
                <li class="bc2"><span>한반도 기후감시</span></li>
                <li class="bc3"><span>엘리뇨·라니냐</span></li>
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
  <script src="js/jquery.js" charset="utf-8"></script>
  <script src="js/common.ui.js" charset="utf-8"></script>
  <script src="js/view_common.js" charset="utf-8"></script>
  <script src="js/jquery-ui.min.js" charset="utf-8"></script>
  <script src="js/leftmenu.js" charset="utf-8"></script>
  <script>
  var selected_date = "";
  var selectedYoso = [];
  var time = "";
  
  var depth1Id = "1";  // "GCM"
  var depth2Id = "13";  // "기후인자"
  var range = "NH"; //전지구
  
  var depth1 = menuList.depth1.find(item => item.id === depth1Id);
  var depth2 = depth1.depth2.find(item => item.id === depth2Id);
  var leftmenu_Yoso = leftMenuList.depth3.find(item => item.id === depth2Id)[range]
  
  $(document).ready(function() {
    //time
    selected_date = $("#datepicker").val(); //2025-02-14
    time = selected_date.replace(/-/g, ''); //20250214
    //체크박스가 없으므로 별도로 selectedYoso에 넣어준다.
	 for (var i = 0; i < leftmenu_Yoso.length; i++) {
	  selectedYoso.push({ range: range, yoso: leftmenu_Yoso[i].label });
	 }
   console.log(selectedYoso);
   // 페이지 진입시 이미지 로드
   drawImages_all(selectedYoso, depth1.label, depth2.label, "(엘리뇨라니냐)");

  });
  
  // '검색' 버튼 클릭 시 -> 날짜만 반영
  $(".btn_search").on("click", function() {
    searchEvent(leftmenu_Yoso, "GCM", "엘리뇨라리냐", "NH", "(엘리뇨라니냐)");
	//체크박스가 없으므로 별도로 selectedYoso에 넣어준다.
	for (var i = 0; i < leftmenu_Yoso.length; i++) {
	  selectedYoso.push({ range: range, yoso: leftmenu_Yoso[i].label });
	} 	
  	//라디오버튼 초기값
  	$(".date_btn#radio_0").prop('checked', true); // '이번달'로 리셋
 	// 업로드 된 이미지 전부 지우고 새로운 이미지 추가
	drawImages_all(selectedYoso, depth1.label, depth2.label, "(엘리뇨라니냐)");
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
      time = calculated_date.replace(/-/g, ''); // 날짜 변환 (ex 20250207)
      // 업로드 된 이미지 전부 지우고 새로운 이미지 추가
	  $(".content_block").empty();
	  drawImages_all(selectedYoso, depth1.label, depth2.label, "(엘리뇨라니냐)");
  });
  </script>
</body>
</html>