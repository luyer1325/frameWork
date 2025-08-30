<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
<%@ taglib prefix="form"   uri="http://www.springframework.org/tags/form" %>
<html lang="ko">
<%@ include file="/WEB-INF/jsp/common/head.jsp" %>
<head>
<meta http-equiv="Content-Type" content="text/html;charset=UTF-8" />
<meta http-equiv="X-UA-Compatible" content="IE=edge" />
<title>국가기후예측시스템</title>
<link rel="stylesheet" href="css/import.css" media="all" />
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://code.jquery.com/ui/1.12.1/jquery-ui.min.js"></script>
</head>
<body>
  <div class="wrapper">
    <div class="header">
      <div class="logo">
        <img src="./images/logo.png" alt="로고" />
        <span>중·장기 농업 기후 예측 시스템</span>
      </div>
      <div class="menu_area">
        <nav  class="main-menu">
          <ul>
            <li class="active"><a href="">전지구기후감시</a>
              <ul class="submenu active">
                <li><a href="" class="active">기후인자</a></li>
                <li><a href="">북극해빙</a></li>
                <li><a href="">엘니뇨·라니냐</a></li>
                <li><a href="">전지구공간</a></li>
                <li><a href="">전지구시계열</a></li>
              </ul>
            </li>
            <li><a href="">전지구기후예측모델</a>
              <ul class="submenu">
                <li><a href="">공간분석</a></li>
                <li><a href="">시계열</a></li>
                <li><a href="">테이블</a></li>
              </ul>
            </li>
            <li><a href="">상세예측모델</a>
              <ul class="submenu">
                <li><a href="">공간분석</a></li>
                <li><a href="">시계열</a></li>
                <li><a href="">테이블</a></li>
              </ul>
            </li>
          </ul>
        </nav>
      </div>
    </div>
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
              <input type="text" class="input_cal datepicker" id="datepicker">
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
                  <input class="date_btn" id="radio_-10" type="radio" name="date" value="-10">
                    <label for="radio_-10">-10주</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-9" type="radio" name="date" value="-9">
                    <label for="radio_-9">-9주</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-8" type="radio" name="date" value="-8">
                    <label for="radio_-8">-8주</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-7" type="radio" name="date" value="-7">
                    <label for="radio_-7">-7주</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-6" type="radio" name="date" value="-6">
                    <label for="radio_-6">-6주</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-5" type="radio" name="date" value="-5">
                    <label for="radio_-5">-5주</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-4" type="radio" name="date" value="-4">
                    <label for="radio_-4">-4주</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-3" type="radio" name="date" value="-3">
                    <label for="radio_-3">-3주</label>
                  </div>
                  <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-2" type="radio" name="date" value="-2">
                    <label for="radio_-2">-2주</label>
                </div>
                <div class="date_radio_btn rd_s01">
                  <input class="date_btn" id="radio_-1" type="radio" name="date" value="-1">
                    <label for="radio_-1">-1주</label>
                  </div>
                  <div class="date_radio_btn rd_s02">
                  <input class="date_btn" id="radio_0" type="radio" name="date" value="0" checked="">
                    <label for="radio_0">이번주</label>
                  </div>
                  <div class="date_radio_btn rd_s02">
                  <input class="date_btn" id="radio_1" type="radio" name="date" value="1">
                    <label for="radio_1">+1주</label>
                  </div>
                  <div class="date_radio_btn rd_s02">
                  <input class="date_btn" id="radio_2" type="radio" name="date" value="2">
                    <label for="radio_2">+2주</label>
                  </div>
                  <div class="date_radio_btn rd_s02">
                  <input class="date_btn" id="radio_3" type="radio" name="date" value="3">
                    <label for="radio_3">+3주</label>
                  </div>
                  <div class="date_radio_btn rd_s02">
                  <input class="date_btn" id="radio_4" type="radio" name="date" value="4">
                    <label for="radio_4">+4주</label>
                  </div>
                  <div class="date_radio_btn rd_s02">
                  <input class="date_btn" id="radio_5" type="radio" name="date" value="5">
                    <label for="radio_5">+5주</label>
                  </div>
                  &nbsp;
                  <button type="button" class="btn primary btn_play">
                  <span class="icon_play">자동재생</span>
                  </button>   
                </div>
            </div>
          </li>
        </ul>
        </div>
      </div>
      <!-- LNB 영역 // -->  
      <main> 
        <div class="content full">
          <h2 class="hide">엘리뇨 라니냐냐</h2>
          <div class="breadcrumb">
            <ul>
                <li class="bc1"><a href="/cpd/index.html">HOME</a></li>
                <li class="bc2"><span>전지구기후감시시</span></li>
                <li class="bc3"><span>엘리뇨 라니냐냐</span></li>
            </ul>
            <p class="info_txt">아래 자료는 실시간 모니터링을 위한 것으로, 기상청의 공식 데이터는 '국가기후데이터센터'(042-481-7503)에 문의해 주시기 바랍니다.</p>
          </div>
          <div class="detail-tab">
            <ul class="tab_menu">
                <li><a href="#tab1">전지구</a></li>
                <li><a href="#tab2">한반도</a></li>
                <li><a href="#tab3">태평양</a></li>
                <li><a href="#tab4">인도양</a></li>
                <li><a href="#tab5">대서양</a></li>
            </ul>
            <div id="tab1" class="tab-content">
              <div class="image-box-container">
                <div class="image-box">
                    <div class="image-box-header">
                        <h3>(예측장) 평균해면기압 편차</h3>
                        <div class="btn_area">
                          <button type="button" class="btn_img_down">이미지 저장</button>
                          <button type="button" class="btn_view">확대하기</button>
                        </div>
                    </div>
                    <div class="img_area">
                      <img src="./images/prod_gskr6_1mon_hano_spat_500_gl_fcst_w01_20250210.png" alt="이미지 1">
                    </div>
                </div>
                <div class="image-box">
                  <div class="image-box-header">
                    <h3>(예측장) 평균해면기압 편차</h3>
                    <div class="btn_area">
                      <button type="button" class="btn_img_down">이미지 저장</button>
                      <button type="button" class="btn_view">확대하기</button>
                    </div>
                </div>
                <div class="img_area">
                  <img src="./images/ssttlon5_c.gif" alt="이미지 1">
                </div>
                </div>
                <div class="image-box">
                  <div class="image-box-header">
                    <h3>(예측장) 평균해면기압 편차</h3>
                    <div class="btn_area">
                      <button type="button" class="btn_img_down">이미지 저장</button>
                      <button type="button" class="btn_view">확대하기</button>
                    </div>
                </div>
                <div class="img_area">
                  <img src="./images/wkxzteq_anm.gif" alt="이미지 1">
                </div>
                </div>
                <div class="image-box">
                  <div class="image-box-header">
                    <h3>(예측장) 평균해면기압 편차</h3>
                    <div class="btn_area">
                      <button type="button" class="btn_img_down">이미지 저장</button>
                      <button type="button" class="btn_view">확대하기</button>
                    </div>
                </div>
                <div class="img_area">
                  <img src="./images/ssta_c.gif" alt="이미지 1">
                </div>
                </div>
              </div>
            </div>
            <div id="tab2" class="tab-content">
              <div class="image-box-container">
                <div class="image-box">
                    <div class="image-box-header">
                        <h3>(예측장) 평균해면기압 편차</h3>
                        <div class="btn_area">
                          <button type="button" class="btn_img_down">이미지 저장</button>
                          <button type="button" class="btn_view">확대하기</button>
                        </div>
                    </div>
                    <div class="img_area">
                      <img src="./images/prod_gskr6_1mon_hano_spat_500_gl_fcst_w01_20250210.png" alt="이미지 1">
                    </div>
                </div>
                <div class="image-box">
                  <div class="image-box-header">
                    <h3>(예측장) 평균해면기압 편차</h3>
                    <div class="btn_area">
                      <button type="button" class="btn_img_down">이미지 저장</button>
                      <button type="button" class="btn_view">확대하기</button>
                    </div>
                </div>
                <div class="img_area">
                  <img src="./images/ssttlon5_c.gif" alt="이미지 1">
                </div>
                </div>
                <div class="image-box">
                  <div class="image-box-header">
                    <h3>(예측장) 평균해면기압 편차</h3>
                    <div class="btn_area">
                      <button type="button" class="btn_img_down">이미지 저장</button>
                      <button type="button" class="btn_view">확대하기</button>
                    </div>
                </div>
                <div class="img_area">
                  <img src="./images/wkxzteq_anm.gif" alt="이미지 1">
                </div>
                </div>
                <div class="image-box">
                    <div class="image-box-header">
                      <h3>(예측장) 평균해면기압 편차</h3>
                      <div class="btn_area">
                        <button type="button" class="btn_img_down">이미지 저장</button>
                        <button type="button" class="btn_view">확대하기</button>
                      </div>
                  </div>
                  <div class="img_area">
                    <img src="./images/ssta_c.gif" alt="이미지 1">
                  </div>
                </div>
              </div>
            </div>
            <div id="tab3" class="tab-content">
                <h2>태평양 기후 정보</h2>
                <img src="https://via.placeholder.com/600x300?text=태평양" alt="태평양 이미지">
                <p>태평양 지역의 해양 기후와 엘니뇨 현상에 대한 데이터입니다.</p>
            </div>
            <div id="tab4" class="tab-content">
                <h2>인도양 기후 정보</h2>
                <img src="https://via.placeholder.com/600x300?text=인도양" alt="인도양 이미지">
                <p>인도양의 기온과 해류 변화에 대한 분석입니다.</p>
            </div>
            <div id="tab5" class="tab-content">
                <h2>대서양 기후 정보</h2>
                <img src="https://via.placeholder.com/600x300?text=대서양" alt="대서양 이미지">
                <p>대서양의 기후 패턴과 폭풍 발생 가능성에 대한 정보입니다.</p>
            </div>
          </div>
        </div>
      </main>
    </div>
    <!-- CONTENT 영역 // --> 
  </div>
  <script>
  $(document).ready(function() {
    // 초기 active 상태 저장
    const initialActive = $('.main-menu > ul > li.active');
    
    $('.main-menu > ul > li').hover(
      function() {
        // 모든 li와 submenu의 active 상태 초기화
        $('.main-menu > ul > li').removeClass('active');
        $('.submenu').removeClass('active');

        // 현재 호버 중인 li와 하위 submenu에 active 추가
        $(this).addClass('active');
        $(this).find('.submenu').addClass('active');
      },
      function() {
        // 호버가 끝나면 현재 li와 submenu에서 active 제거
        $(this).removeClass('active');
        $(this).find('.submenu').removeClass('active');

        // 처음 로드된 active 상태로 되돌리기
        initialActive.addClass('active');
        initialActive.find('.submenu').addClass('active');
      }
    );
  });


  // 각 부모 체크박스 클릭 시 해당 ul 안의 모든 자식 체크박스 체크/체크 해제
  document.querySelectorAll('.parent-checkbox').forEach(function(parentCheckbox) {
    parentCheckbox.addEventListener('click', function() {
      const isChecked = this.checked;
      // 해당 ul 내의 모든 .check_box 상태 변경
      const parentLi = this.closest('li');
      const childCheckboxes = parentLi.querySelectorAll('.check_box');
      
      childCheckboxes.forEach(function(childCheckbox) {
        childCheckbox.checked = isChecked;
      });
    });
  });
  // 각 자식 체크박스 클릭 시 상위 ul의 체크박스 상태 변경
  document.querySelectorAll('.check_box').forEach(function(childCheckbox) {
    childCheckbox.addEventListener('click', function() {
      const parentUl = this.closest('ul');  // 클릭된 체크박스의 상위 ul
      const parentCheckbox = parentUl.closest('li').querySelector('.parent-checkbox'); // 상위 ul의 parent-checkbox 찾기
      
      // 해당 ul 내 모든 자식 체크박스를 가져옴
      const childCheckboxes = Array.from(parentUl.querySelectorAll('.check_box'));

      // 하위 체크박스들 중 하나라도 체크되었는지 확인
      const anyChecked = childCheckboxes.some(function(child) {
        return child.checked;
      });

      // 하위 체크박스들이 모두 체크되었는지 확인
      const allChecked = childCheckboxes.every(function(child) {
        return child.checked;
      });

      // 하위 체크박스들이 모두 체크되었으면 상위 체크박스를 체크
      if (allChecked) {
        parentCheckbox.checked = true;
      }
      // 하나라도 체크된 상태라면 상위 체크박스를 체크 상태로
      else if (anyChecked) {
        parentCheckbox.checked = true;
      }
      // 하위 체크박스들이 모두 체크 해제되면 상위 체크박스를 해제
      else {
        parentCheckbox.checked = false;
      }
    });
  });


  $(document).ready(function() {
    var today = new Date();
    var formattedDate = today.toISOString().substring(0, 10); // yyyy-mm-dd 형식
    $("#datepicker").val(formattedDate);

    $.datepicker.regional['ko'] = {
          closeText: "닫기",
          prevText: "이전달",
          nextText: "다음달",
          currentText: "오늘",
          monthNames: ["1월", "2월", "3월", "4월", "5월", "6월", 
                      "7월", "8월", "9월", "10월", "11월", "12월"],
          monthNamesShort: ["1월", "2월", "3월", "4월", "5월", "6월", 
                            "7월", "8월", "9월", "10월", "11월", "12월"],
          dayNames: ["일요일", "월요일", "화요일", "수요일", "목요일", "금요일", "토요일"],
          dayNamesShort: ["일", "월", "화", "수", "목", "금", "토"],
          dayNamesMin: ["일", "월", "화", "수", "목", "금", "토"],
          weekHeader: "주",
          dateFormat: "yy-mm-dd",
          firstDay: 0,
          isRTL: false,
          showMonthAfterYear: true,

      };
      $.datepicker.setDefaults($.datepicker.regional['ko']);
      // Datepicker 적용
      $("#datepicker").datepicker({
          showButtonPanel: true,
          changeMonth: true,   // 월 선택 기능 활성화
          changeYear: true,    // 년도 선택 기능 활성화
          dateFormat: "yy-mm-dd",
          onSelect: function(dateText) {
              $(this).val(dateText);
          },
          beforeShow: function(input, inst) {
              // Today 버튼에 클릭 이벤트 추가
              setTimeout(function() {
                  $(".ui-datepicker-current").off("click").on("click", function() {
                      $(input).datepicker("setDate", new Date());
                      $(input).datepicker("hide");  // 달력 강제 닫기
                      $(input).blur();              // 포커스 아웃
                  });
              }, 1);
          }
      });
      // 이전 달 이동
      $(".btn_date_prev").on("click", function() {
          var currentDate = $("#datepicker").datepicker("getDate");
          currentDate.setMonth(currentDate.getMonth() - 1);
          $("#datepicker").datepicker("setDate", currentDate);
      });

      // 다음 달 이동
      $(".btn_date_next").on("click", function() {
          var currentDate = $("#datepicker").datepicker("getDate");
          currentDate.setMonth(currentDate.getMonth() + 1);
          $("#datepicker").datepicker("setDate", currentDate);
      });

      // 인풋박스에 커서 및 포커싱 스타일 적용
      $("#datepicker").css({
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

  $(document).ready(function(){
    $(".btn_view").click(function(){
        $(".modal-overlay").css({
            "opacity": "1",
            "visibility": "visible"
        });
    });

    $(".modal-close").click(function(){
        $(".modal-overlay").css({
            "opacity": "0",
            "visibility": "hidden"
        });
    });
});
const tabs = document.querySelectorAll('.tab_menu a');
        const contents = document.querySelectorAll('.tab-content');

        tabs.forEach(tab => {
            tab.addEventListener('click', function(e) {
                e.preventDefault(); // 링크 기본 동작 막기

                // 모든 탭과 콘텐츠 비활성화
                tabs.forEach(t => t.classList.remove('active'));
                contents.forEach(c => c.classList.remove('active'));

                // 클릭한 탭과 해당 콘텐츠 활성화
                this.classList.add('active');
                const targetId = this.getAttribute('href').substring(1); // #tab1 -> tab1
                document.getElementById(targetId).classList.add('active');
            });
        });

        // 페이지 로드 시 첫 번째 탭 활성화
        tabs[0].classList.add('active');
        contents[0].classList.add('active');
  </script>
  <script src="js/jquery.js" charset="utf-8"></script>
  <script src="js/common.ui.js" charset="utf-8"></script>
  <script src="js/jquery-ui.min.js" charset="utf-8"></script>
</body>
</html>