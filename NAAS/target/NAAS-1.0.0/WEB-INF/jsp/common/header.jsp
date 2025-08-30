<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
  <div class="header">
    <div class="logo">
      <img src="./images/logo.png" alt="로고" />
      <span>중·장기 농업 기후 예측 시스템</span>
    </div>
    <div class="menu_area">
      <nav class="main-menu">
        <ul id="menu-list">
        </ul>
      </nav>
    </div>
  </div>
  <div class="modal-overlay" id="modal_overlay" onclick="closeModal(event)">
    <div class="modal-content" id="modal_content">
      <div class="modal-header" id="modal_header">
        <span class="modal-title" id="modal_title"></span>
        <button class="modal-close" id="modal_close" onclick="closeModalButton(event)"></button>
      </div>
      <!-- 모달 콘텐츠 -->
      <div class="modal-body" id="modal_body">
        <img id="modalImage" src="" alt="큰 이미지">
      </div>
    </div>
  </div>
  <input type="hidden" id="imgPath" value="<%= request.getAttribute("imgPath") %>">
  <script>
  // 메뉴 생성 함수
  function generateMenu(menuData, parentElement) {
    menuData.forEach(item => {
      // depth1 메뉴 항목 생성
      let menuItem = document.createElement('li');
      let menuLink = document.createElement('a');
      menuLink.href = item.url;
      menuLink.innerHTML = item.name;
      menuItem.appendChild(menuLink);

      // depth2 메뉴항목 생성 (depth1 하위에)
      if (item.depth2) {
        let subMenu = document.createElement('ul');
        subMenu.classList.add('submenu');
        item.depth2.forEach(subItem => {
          let subMenuItem = document.createElement('li');
          let subMenuLink = document.createElement('a');
          subMenuLink.href = subItem.url;
          subMenuLink.innerHTML = subItem.name;
          subMenuItem.appendChild(subMenuLink);

          subMenu.appendChild(subMenuItem);
        });
        menuItem.appendChild(subMenu);
      }

      parentElement.appendChild(menuItem);
    });
  }
  // 메뉴 생성 시작
  const menuListElement = document.getElementById('menu-list');
  generateMenu(menuList.depth1, menuListElement);


  $(document).ready(function () {
    // 현재 URL에서 마지막 경로 가져오기
    let currentPath = window.location.pathname;

    // 네비게이션의 모든 링크를 검사
    $(".main-menu a").each(function () {
        let menuPath = $(this).attr("href");

        // 현재 URL과 메뉴 URL이 같다면 active 적용
        if (menuPath && menuPath.includes(currentPath)) {
            $(this).addClass("active"); // 현재 메뉴에 active 추가(a태그에)
            $(this).parents(".submenu").addClass("active"); // 서브메뉴(ul)도 active 추가
              $(this).closest("ul.submenu").parent("li").addClass("active"); // 최상위 메뉴 active 추가
        }
    });

    //메뉴 클릭 이벤트
    $(".main-menu a").click(function () {
        $(".main-menu li, .main-menu .submenu li").removeClass("active"); // 기존 active 제거
        $(this).addClass("active"); // 클릭한 링크에 active 추가
          $(this).closest("ul.submenu").parent("li").addClass("active");
        //$(this).closest("li").addClass("active"); // 부모 li에도 active 추가
        $(this).parents(".submenu").addClass("active"); // 서브메뉴도 active 추가
    });

  });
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
  
  //모달 열기는 페이지마다 다를 수 있어 별도 .jsp에 작성
  
  //모달 닫기 (그냥 닫기)
  function closeModalButton(e) {
    $("#modal_overlay").css({
      "opacity": "0",
      "visibility": "hidden"
    });
  }
  
  /*
  //모달 닫기 (스르르닫기)
  function closeModalButton(e) {
    $(".modal-overlay").css("opacity", "0");
    setTimeout(() => {
          $("#modal_overlay").css("visibility", "hidden");
    }, 300);
  }
  */
  
  //모달 바깥 영역 클릭 시 닫기
  function closeModal(e) {
    if (e.target === e.currentTarget) {
      // 모달 닫기 애니메이션 (opacity 0으로 스르르 사라짐)
      $("#modal_overlay").css("opacity", "0");

      setTimeout(() => {
          $("#modal_overlay").css("visibility", "hidden");
      }, 300); // opacity를 스르르 변경시킨 후 visibility를 변경
    }
  }


  </script>
</html>
  
    