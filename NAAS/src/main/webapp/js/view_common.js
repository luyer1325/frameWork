//leftmenu
  $(document).ready(function(){
  var snb = $('aside ul').prev('a');
  var snb_nav = $('aside li');

  snb.addClass('dpth2');
  snb_nav.each(function(){
      if($(this).hasClass('on')){
        $(this).children('ul').show();
      }
  });

  snb.on('click', function(){
      $(this).parent().addClass('on').children('ul').stop().slideDown(400);
      $(this).parent().siblings('li').removeClass('on').children('ul').stop().slideUp(200);
      return false;
  });
  });

  const menu = document.getElementById('sideMenu');
  const mainContent = document.getElementById('mainContent');
  const menuBtn = document.getElementById('menuBtn');
  const closeBtn = document.getElementById('closeBtn');

  // 메뉴 열기
  menuBtn.addEventListener('click', function() {
      menu.style.width = '200px';
      menu.style.display = 'block';
      mainContent.style.width = 'calc(100% - 230px)';
      mainContent.style.marginLeft = '0'
      menuBtn.style.display = 'none';
      closeBtn.style.display = 'block';
  });

  // 메뉴 닫기
  closeBtn.addEventListener('click', function() {
      menu.style.width = '0';
      menu.style.display = 'none';
      mainContent.style.width = 'calc(100% - 40px)';
      mainContent.style.marginLeft = '0'
      closeBtn.style.display = 'none';
      menuBtn.style.display = 'block';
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

  //한정수작업 //
	/*
  //now 버튼 (일단 새로고침)
  $("#btn_now").on("click", function() {
	console.log("새로고침버튼");
    location.reload(); // 페이지 새로고침
  });
  */
  
  // menu.js로 leftmenu 만들기
  function MakeLeftMenu(leftmenu_Yoso){
    $('#treeDemo').empty();// 기존 leftmenu지우기

    // 항목들이 있을 경우, for문으로 반복하여 li 추가
    if (leftmenu_Yoso && leftmenu_Yoso.length > 0) {
      for (var i = 0; i < leftmenu_Yoso.length; i++) {
        var isChecked = (i === 0) ? 'checked="on"' : '';
        var listItem = '<li class="checks line">' +
        '<input type="checkbox" id="' + leftmenu_Yoso[i].id + '" value="' + leftmenu_Yoso[i].id + '" data-name="' + leftmenu_Yoso[i].name + '" class="parent-checkbox" ' + isChecked + '>' +
        '<label for="' + leftmenu_Yoso[i].id + '" class="check_label_point">' + leftmenu_Yoso[i].label + '</label>' + '</li>';
        $('#treeDemo').append(listItem);
      }
    }
  }
  
  //체크박스 이벤트
  function checkboxAction(depth1, depth2, range){
    //leftmenu(체크박스) 바뀔 때 마다.
	$(".parent-checkbox").change(function() {
	  //클릭한 체크박스
	  var Yoso = $(this).next("label").text().trim();
	  var title = $(this).data("name");
	  //var newImageSrc = imgPath + depth1 + "/" + depth2 + "/" + range + "/" + Yoso + "/" + time + ".png"; // 이미지 경로
	  var newImageSrc = pathRules.getTotalImagePath(depth1, depth2, range, Yoso, dateSelector, time);
	  // off -> on 
	  if ($(this).prop("checked")) {
        // 체크박스 상태가 on으로 바뀌었을 때 selectedYoso 배열에 요소 추가
        selectedYoso.push({ range: range, yoso: Yoso, title:title });
	    // 체크박스 상태가 on으로 바뀌었을 때 이미지 추가
	    var newContent = 
	      '<div class="content_item_box v_7_82" id="' + Yoso + '">' +
	        '<div class="content_title">' +
	          '<h4>' + title + '</h4>' +
	            '<div class="btn_area">' + 
	            '<button type="button" class="btn_img_down" id="btn_img_down"> 이미지 저장</button>' +
	            '<button type="button" class="btn_view" onclick="openModal(this)" id="btn_view">확대하기</button>' + 
	            '</div>' +
	          '</div>' +
	        '<div class="content_item flex-st">' +
	          '<img id="contentImage" src="' + newImageSrc + '" onerror="this.onerror=null; this.src=\'./images/img_noimage.png\';" alt="">' +
	        '</div>' +
	      '</div>';

	    //이미지 추가
	    var $newContent = $(newContent);
	    $("#content_block").append($newContent);
	    
	    //다운로드 버튼 찾기
		var downloadBtn = $newContent.find(".btn_img_down");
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
	  }
	  // 체크박스가 체크 해제된 상태로 바뀌었을 때 (on -> off)
	  else {
	    // 체크박스 상태가 on으로 바뀌었을 때 selectedYoso 배열에서 요소 제거
      	selectedYoso = selectedYoso.filter(item => !(item.range === range && item.yoso === Yoso));
	    // 체크박스 상태가 on으로 바뀌었을 때 이미지 삭제
	  	$("#" + Yoso).remove();
	  }	
	});
  }
  
  

  
  //자동재생 이벤트
  function radioPlay(){
    let buttons = $("#" + dateSelector + "_buttons").find("input"); // div 버튼들 가져오기
    for (let i = 0; i < buttons.length; i++) {
        setTimeout(() => {
            $(buttons[i]).trigger("click"); // 현재 div 클릭
        }, i * 1000); // 0.5초 간격으로 실행
    }
  }

  
//달력	
  $(document).ready(function() {
    var datepickerElement = document.getElementById("datepicker");
    
    if (datepickerElement) {
      var serverTimeStr = document.getElementById("datepicker").getAttribute("data-time");
      var formattedDate = new Date(serverTimeStr).toISOString().substring(0, 10);
      console.log("서버 시간 (yyyy-mm-dd 형식):", formattedDate); // 출력: 2025-02-24
      // Datepicker에 값 설정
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
          if ($("#datepicker_month").length > 0) return; // 월별달력일때는 이 버튼 액션X
          var currentDate = $("#datepicker").datepicker("getDate");
          currentDate.setMonth(currentDate.getMonth() - 1);
          $("#datepicker").datepicker("setDate", currentDate);
        });

        // 다음 달 이동
        $(".btn_date_next").on("click", function() {
          if ($("#datepicker_month").length > 0) return; // 월별달력일때는 이 버튼 액션X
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
    }
     
  });

	
  