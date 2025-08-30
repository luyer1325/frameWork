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
    			<option value="weekly" selected>주별</option>
    			<option value="monthly">순별</option>
              </select>
              <button class="btn primary btn_now" id="btn_now">
                <div class="icon_reset"></div>NOW
              </button>
              <button type="button" class="btn line btn_date_prev">
                <span class="icon_prev">
                  <em class="blind">이전</em>
                </span>
              </button>
              <input type="text" class="input_cal datepicker" id="datepicker" data-time="${lastTime}">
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
                <li class="bc2"><span>한반도 기후감시 모아보기(?)</span></li>
                <li class="bc3"><span>분포도(?)</span></li>
            </ul>
            <p class="info_txt">아래 자료는 실시간 모니터링을 위한 것으로, 기상청의 공식 데이터는 '국가기후데이터센터'(042-481-7503)에 문의해 주시기 바랍니다.</p>
          </div>
          <div class="image-contents-list">
            <div class="image-item">
                <div class="image-header">
                    <h3>(예측장) 평균해면기압 편차</h3>
                </div>
                <img src="./images/img_sample01.png" alt="이미지 1">
            </div>
            <div class="image-item">
                <div class="image-header">
                    <h3>(예측장) 평균해면기압 편차</h3>
                </div>
                <img src="./images/img_sample02.png" alt="이미지 2">
            </div>
            <div class="image-item">
                <div class="image-header">
                    <h3>(예측장) 평균해면기압 편차</h3>
                </div>
                <img src="./images/img_sample03.png" alt="이미지 3">
            </div>
            <div class="image-item">
              <div class="image-header">
                  <h3>(예측장) 평균해면기압 편차</h3>
              </div>
              <img src="./images/img_sample04.png" alt="이미지 3">
            </div>
            <div class="image-item">
              <div class="image-header">
                  <h3>(예측장) 평균해면기압 편차</h3>
              </div>
              <img src="./images/img_sample01.png" alt="이미지 3">
            </div>
            <div class="image-item">
              <div class="image-header">
                  <h3>(예측장) 평균해면기압 편차</h3>
              </div>
              <img src="./images/img_sample02.png" alt="이미지 3">
            </div>
            <div class="image-item">
              <div class="image-header">
                  <h3>(예측장) 평균해면기압 편차</h3>
              </div>
              <img src="./images/img_sample01.png" alt="이미지 1">
            </div>
            <div class="image-item">
                <div class="image-header">
                    <h3>(예측장) 평균해면기압 편차</h3>
                </div>
                <img src="./images/img_sample02.png" alt="이미지 2">
            </div>
            <div class="image-item">
                <div class="image-header">
                    <h3>(예측장) 평균해면기압 편차</h3>
                </div>
                <img src="./images/img_sample03.png" alt="이미지 3">
            </div>
            <div class="image-item">
              <div class="image-header">
                  <h3>(예측장) 평균해면기압 편차</h3>
              </div>
              <img src="./images/img_sample04.png" alt="이미지 3">
            </div>
            <div class="image-item">
              <div class="image-header">
                  <h3>(예측장) 평균해면기압 편차</h3>
              </div>
              <img src="./images/img_sample01.png" alt="이미지 3">
            </div>
            <div class="image-item">
              <div class="image-header">
                  <h3>(예측장) 평균해면기압 편차</h3>
              </div>
              <img src="./images/img_sample02.png" alt="이미지 3">
            </div>
            <div class="image-item">
              <div class="image-header">
                  <h3>(예측장) 평균해면기압 편차</h3>
              </div>
              <img src="./images/img_sample01.png" alt="이미지 1">
            </div>
            <div class="image-item">
                <div class="image-header">
                    <h3>(예측장) 평균해면기압 편차</h3>
                </div>
                <img src="./images/img_sample02.png" alt="이미지 2">
            </div>
            <div class="image-item">
                <div class="image-header">
                    <h3>(예측장) 평균해면기압 편차</h3>
                </div>
                <img src="./images/img_sample03.png" alt="이미지 3">
            </div>
            <div class="image-item">
              <div class="image-header">
                  <h3>(예측장) 평균해면기압 편차</h3>
              </div>
              <img src="./images/img_sample04.png" alt="이미지 3">
            </div>
            <div class="image-item">
              <div class="image-header">
                  <h3>(예측장) 평균해면기압 편차</h3>
              </div>
              <img src="./images/img_sample01.png" alt="이미지 3">
            </div>
            <div class="image-item">
              <div class="image-header">
                  <h3>(예측장) 평균해면기압 편차</h3>
              </div>
              <img src="./images/img_sample02.png" alt="이미지 3">
            </div>
          </div>
        </div>
        </div>
        <footer></footer> 
      </main>
    </div>
    <!-- CONTENT 영역 // --> 
  </div>
  <script src="js/filename_rule.js" charset="utf-8"></script>
  <script src="js/view_common.js" charset="utf-8"></script>
  <script>
  var selectedYoso = [];
  
  $(document).ready(function() {
	//라디오버튼 세팅(초기값)
	dateSelector = $("#date_selector").val();
	$("#" + dateSelector + "_buttons").show();
	$("#" + dateSelector + "_radio_0").prop("checked", true);
  });
  
	//모아보기용 left Menu
  MakeLeftMenu_moa("1");

  //만들어진 버튼에 대해서 클릭 이벤트 바인딩
  $(document).on('click', '.parent-checkbox', function() {
    const isChecked = this.checked;
    const parentLi = $(this).closest('li');
    const childCheckboxes = parentLi.find('.check_box');
    
    childCheckboxes.prop('checked', isChecked);
  });
  
	// 각 자식 체크박스 클릭 시 상위 ul의 체크박스 상태 변경
  $(document).on('click', '.check_box', function() {
      const parentUl = $(this).closest('ul');  // 클릭된 체크박스의 상위 ul
      const parentCheckbox = parentUl.closest('li').find('.parent-checkbox'); // 상위 ul의 parent-checkbox 찾기
      
      // 해당 ul 내 모든 자식 체크박스를 가져옴
      const childCheckboxes = parentUl.find('.check_box');
      
      // 하위 체크박스들 중 하나라도 체크되었는지 확인
      const anyChecked = childCheckboxes.is(':checked');
      const allChecked = childCheckboxes.length === childCheckboxes.filter(':checked').length;
      
      // 하위 체크박스들이 모두 체크되었으면 상위 체크박스를 체크
      if (allChecked) {
          parentCheckbox.prop('checked', true);
      } else if (anyChecked) {
          parentCheckbox.prop('checked', true);
      } else {
          parentCheckbox.prop('checked', false);
      }
  });
	
	
 // 각 부모 체크박스 클릭 시 해당 ul 안의 모든 자식 체크박스 체크/체크 해제
  $(document).on('click', '.parent-checkbox', function() {
      const isChecked = this.checked;
      const parentLi = $(this).closest('li');
      const childCheckboxes = parentLi.find('.check_box');
      
      childCheckboxes.prop('checked', isChecked);
  });
 
  //leftmenu - 초기 디폴트 체크표시	
  var sideMenuList = $('#sideMenu nav ul');
  var firstCheckLi = sideMenuList.find('li.checks').not('li.checks.line').first();
  var firstCheckbox = firstCheckLi.find('input[type="checkbox"]');
  //firstCheckbox.prop('checked', true);
  firstCheckbox.trigger('click');
	//체크 된 항목 정보 가져와서 selectedYoso에 넣어주기
  getCheckedValues();
 
	// 첫번째 li에 온표시
  $('#sideMenu nav ul li').first().addClass('on');

  //모아보기용 leftmenu
  function MakeLeftMenu_moa(depth1Id) {
	  // 'depth1Id'에 맞는 depth1 찾기
	  var depth1 = menuList.depth1.find(item => item.id === depth1Id);
	  console.log(depth1);
	  
	  // 'depth1'을 기반으로 메뉴 구조 생성
	  if (depth1) {
	    // sideMenu 요소 비우기
	    var sideMenuList = $('#sideMenu nav ul');
	    sideMenuList.empty();
	
	    depth1.depth2.forEach(item2 => {
	        // 각 depth2 항목을 담을 <li> 생성
	        var depth2Item = $('<li></li>');
	        var depth2Link = $('<a href=""></a>').text(item2.name);
	        depth2Item.append(depth2Link);
	
	        // depth2 내부에 <ul class="depth2"></ul> 생성
	        var depth2List = $('<ul class="depth2"></ul>');
	
	        // depth2 내부 항목을 담을 <li class="sub-menu-li open"> 생성
	        var subMenuLi = $('<li class="sub-menu-li open"></li>');
	
	        // div.tree_wrap 생성
	        var treeWrap = $('<div class="tree_wrap"></div>');
	
	        // ul.tree#treeDemo 생성
	        var treeUl = $('<ul class="tree" id="treeDemo"></ul>');

	        var depth2 = depth1.depth2.find(item => item.id === item2.id);
	        var range = leftMenuList.depth3.find(item => item.id === item2.id);
	        var keys = Object.keys(range).filter(key => key !== "id"); 

	        // 각 키에 대해 <li>와 <input>, <label>을 생성
			keys.forEach((key, index) => {
			    // 해당 키에 배열이 있고, 배열의 길이가 0보다 크면 <li>를 생성
			    if (range[key] && range[key].length > 0) {
			        // <li class="checks line"> 생성
			        var li = $('<li class="checks line"></li>');
			        
			        // <input type="checkbox"> 생성, id는 index를 사용
			        var checkbox = $('<input type="checkbox" class="parent-checkbox">')
			            .attr("id", key) // id는 key와 index 조합으로 설정
			            .attr("value", key); // value는 key와 index 조합으로 설정
			        
			        // <label> 생성, 텍스트는 key 값으로 설정
			        var label = $('<label class="check_label_point"></label>')
			            .attr("for", key) // for 속성은 input의 id와 일치
			            .text(key); // key 값을 label 텍스트로 사용
			        
			        // <li> 안에 checkbox와 label 추가
			        li.append(checkbox).append(label);
			        
			        var depth3 = leftMenuList.depth3.find(item => item.id === item2.id)[key];
			        
			        // <ul>을 만들어서 하위 항목들을 추가할 준비
					var subMenu = $('<ul></ul>');
					
					// range 배열의 각 항목에 대해서 반복 처리
					depth3.forEach((subItem, subIndex) => {
					    var subLi = $('<li class="checks"></li>'); // 각 항목에 대한 <li> 생성
					    var checkbox = $('<input type="checkbox" class="check_box">') // 체크박스 생성
					        .attr("id", subItem.id) // 서브 아이템의 id 사용
					        .attr("value", subItem.id) // 서브 아이템의 id 값을 value로 설정
					        .attr("data-name", subItem.name)
					        .attr("name", "check_tree"); // name 설정					    
					    var label = $('<label class="check_label"></label>') // 라벨 생성
					        .attr("for", subItem.id) // 라벨의 for 속성은 해당 체크박스의 id
					        .text(subItem.label); // 서브 아이템의 label을 텍스트로 설정
					
					    subLi.append(checkbox).append(label); // <li>에 체크박스와 라벨 추가
					    subMenu.append(subLi); // <ul>에 <li> 추가
					});
					
					li.append(subMenu);
			        
			        // 생성된 <li>를 treeUl에 추가
			        treeUl.append(li);
			    }
			});
			//순서에 맞게 넣기
	        treeWrap.append(treeUl);  
	        subMenuLi.append(treeWrap);
	        depth2List.append(subMenuLi); 
	        depth2Item.append(depth2List); 

	        sideMenuList.append(depth2Item);
	    });

	  }
	}
	
	
  function getCheckedValues() {
    selectedYoso = [];

    // .check_box (체크박스) 중에서 체크된 항목들만 선택
    $('.check_box:checked').each(function() {
        var clickedCheckbox = $(this);  // 클릭된 체크박스를 $(this)로 가져옴

		var depth2 = clickedCheckbox.closest('ul.depth2').prev('a').text();  // depth2를 찾기 위한 방법

        // 클릭된 체크박스의 부모 'li'에서 부모 체크박스 찾기
        var parentLi = clickedCheckbox.closest('li.checks.line');
        var range = parentLi.find('.parent-checkbox').val();
            
       	var yoso = clickedCheckbox.siblings('label.check_label').text(); // range와 depth2를 기준으로 yoso를 찾기

        // 체크된 정보 저장
        selectedYoso.push({depth2: depth2, range: range, yoso: yoso });
    });
  }
  </script>
</body>
</html>