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
          <h2 class="hide">북극 해빙</h2>
          <div class="breadcrumb">
            <ul>
                <li class="bc1"><a href="/cpd/index.html">HOME</a></li>
                <li class="bc2"><span>전지구기후감시시</span></li>
                <li class="bc3"><span>북극해빙</span></li>
            </ul>
            <p class="info_txt">아래 자료는 실시간 모니터링을 위한 것으로, 기상청의 공식 데이터는 '국가기후데이터센터'(042-481-7503)에 문의해 주시기 바랍니다.</p>
          </div>
          <div class="container">
            <div class="three-image-grid" id="three-image-grid">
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
  var depth2Id = "12";  // "기후인자"
  var range = "NH"; //전지구
  
  var depth1 = menuList.depth1.find(item => item.id === depth1Id);
  var depth2 = depth1.depth2.find(item => item.id === depth2Id);
  var leftmenu_Yoso = leftMenuList.depth3.find(item => item.id === depth2Id)[range]
  console.log(leftmenu_Yoso);
  $(document).ready(function() {
    //time
    selected_date = $("#datepicker").val(); //default 날짜 값 = (현재 날짜 , ex 2025-02-14)
    time = selected_date.replace(/-/g, ''); //날짜 변환 (ex 20250214)

    // 페이지 진입시 이미지 로드
    drawImages_all(leftmenu_Yoso, depth1.label, depth2.label);
  });

  // '검색' 버튼 클릭 시 -> (일단) 날짜만 반영
  function searchAction(){
    selected_date = $("#datepicker").val() || $("#datepicker_month").val(); //선택된 날짜
	time = selected_date.replace(/-/g, '');//날짜 변환
	
	$("#three-image-grid").empty(); //그렸던 모든 이미지 삭제
 	drawImages_all(leftmenu_Yoso, depth1.label, depth2.label);
  }
  
  //Now 버튼 
  function nowAction(){
	var serverTimeStr = $("#datepicker").attr("data-time");
	selected_date = new Date(serverTimeStr).toISOString().substring(0, 10);
    time = selected_date.replace(/-/g, '');//날짜 변환
    $("#datepicker").val(selected_date);
  	$("#three-image-grid").empty(); //그렸던 모든 이미지 삭제
 	drawImages_all(leftmenu_Yoso, depth1.label, depth2.label);
  }
  
  
  //한번에 여러 이미지(3장) 띄우기
  function drawImages_all(leftmenu_Yoso, depth1, depth2){
    for (let i = 0; i < leftmenu_Yoso.length; i++) {
   	  //영역 +요소 +날짜 이용해서 이미지 넣기
  	  //var newImageSrc = imgPath + depth1 + "/" + depth2 + "/" + range + "/" + leftmenu_Yoso[i].label + "/" + "daily" + "/" + time + ".png"; // 이미지 경로
  	  var newImageSrc = pathRules.getTotalImagePath(depth1, depth2, range, leftmenu_Yoso[i].label, "daily", time);
  	  var newContent = 
  	    '<div class="image-section">' +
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
	  $("#three-image-grid").append(newContent);
	  
	  // 각 이미지에 대해 다운로드 버튼 설정
      $("#btn_img_down_" + i).on("click", function () {
    	var downloadBtn = $("#btn_img_down_" + i);
    	var image = $("#contentImage_" + i); // 이미지 띄우는 요소

        var imageSrc = image.attr("src");  // 이미 로드된 이미지를 가져옴
        console.log("이미지 경로:", imageSrc);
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
	
    var imgSrc = $button.closest(".image-section").find(".img_area img").attr("src"); // 현재 버튼과 같은 묶음 내의 이미지 찾기
    var title = $button.closest(".image-section").find(".image-box-header h3").text(); // 이미지 이름(헤더)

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