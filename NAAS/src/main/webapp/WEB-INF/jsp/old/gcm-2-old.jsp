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
              <input type="text" class="input_cal datepicker" id="datepicker" data-time="${serverTime}">
              <button type="button" class="btn line btn_date_next">
                <span class="icon_next"><em class="blind">다음</em>
                </span>
              </button>
            </li>
            <li><button class="btn btn_search">검색</button></li>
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
                <li class="bc2"><span>전지구기후감시</span></li>
                <li class="bc3"><span>북극해빙</span></li>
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
  <script src="js/view_common.js" charset="utf-8"></script>
  <script src="js/common.ui.js" charset="utf-8"></script>
  <script src="js/jquery-ui.min.js" charset="utf-8"></script>
  <script src="js/leftmenu.js" charset="utf-8"></script>
  <script>
  var selected_date = "";
  var selectedYoso = [];
  var time = "";
  
  var depth1Id = "1";  // "GCM"
  var depth2Id = "12";  // "기후인자"
  var range = "NH"; //전지구
  
  var depth1 = menuList.depth1.find(item => item.id === depth1Id);
  var depth2 = depth1.depth2.find(item => item.id === depth2Id);
  var leftmenu_Yoso = leftMenuList.depth3.find(item => item.id === depth2Id)[range]
  
  $(document).ready(function() {
    //time
    selected_date = $("#datepicker").val(); //default 날짜 값 = (현재 날짜 , ex 2025-02-14)
    time = selected_date.replace(/-/g, ''); //날짜 변환 (ex 20250214)
    //체크박스가 없으므로 별도로 selectedYoso에 넣어준다.
	for (var i = 0; i < leftmenu_Yoso.length; i++) {
	  selectedYoso.push({ range: range, yoso: leftmenu_Yoso[i].label, title: leftmenu_Yoso[i].name });
	}
    // 페이지 진입시 이미지 로드
    drawImages_all(selectedYoso, depth1.label, depth2.label);
  });

  // '검색' 버튼 클릭 시 -> (일단) 날짜만 반영
  $(".btn_search").on("click", function() {
    searchEvent(leftmenu_Yoso, depth1.label, depth2.label, range);
	//체크박스가 없으므로 별도로 selectedYoso에 넣어준다.
	selectedYoso=[]; //선택된 요소 초기화
	for (var i = 0; i < leftmenu_Yoso.length; i++) {
	  selectedYoso.push({ range: range, yoso: leftmenu_Yoso[i].label, title: leftmenu_Yoso[i].name});
	} 	
 	drawImages_all(selectedYoso, depth1.label, depth2.label);
  });
  </script>
</body>
</html>