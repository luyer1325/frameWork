var timer = '';
var curr = 0;

//LNB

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
  

/*
//달력
//한정수 수정 (월단위로 동작하게)

$(document).ready(function() {

    $( "#fdate" ).datepicker({
         showOn: "button",
         buttonImage: "images/ico_cal.png",
         buttonImageOnly: true,
         dateFormat : "yy-mm-dd",
         defaultDate: "0d",

//       minDate : -100,  // 시간 입력 포맷
//   yearRange: "1999:c",
yearRange: "-100:+0",
        minDate : "1990-01-01",
timeFormat: "hh:mm tt",
         dayNamesMin: ['일','월', '화', '수', '목', '금', '토'],
         monthNames: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
         monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
         onClose: function(dateText) {
             $("#tdate").datepicker( "option", "minDate", dateText);
             fn_datePickerStyle();
         },
         changeYear: function(dateText) {
             $("#tdate").datepicker( "option", "changeYear", true);
         },
         changeMonth: function(dateText) { 
             $("#tdate").datepicker( "option", "changeMonth", true);
         }
    });

    $( "#tdate" ).datepicker({
        showOn: "button",
        buttonImage: "images/ico_cal.png",
        buttonImageOnly: true,
        dateFormat : "yy-mm-dd",
        minDate : -100,
        dayNamesMin: ['일','월', '화', '수', '목', '금', '토'],
        monthNames: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
        monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
        onClose: function(dateText) {
            $("#fdate").datepicker( "option", "maxDate", dateText);
            fn_datePickerStyle();
        },
        changeYear: function(dateText) {
            $("#fdate").datepicker( "option", "changeYear", true);
        },
        changeMonth: function(dateText) {
            $("#fdate").datepicker( "option", "changeMonth", true);
        }
    });

    fn_datePickerStyle();

    $('#afaxRecv').on('click', function(e) {
        $('#pageIndex').val('1');
        $('#page').val('1');
        e.preventDefault();
        goFaxSendResultList();
    });

    $('#pageSizeUsr').on('keypress', function(e) {
        if (e.keyCode == 13) {
            MovePage(1);
        }
    });

});

function fn_datePickerStyle() {
    $("img.ui-datepicker-trigger").attr("style", " ");
}
*/

//법령 아코디언

function myFunction(id) {
    var x = document.getElementById(id);
    var showYn = x.style.display;

    if(showYn == 'none') {
    	x.style.display = '';
    } else {
    	x.style.display = 'none';
    }

}









//   이정윤 작업 

function menuClose() {
    document.getElementById("main").style.marginLeft = "0px";
    document.getElementById("main").style.width = "100%";
    document.getElementById("menu").style.display = "none";
    document.getElementById("closeNav").style.display = "none";
    document.getElementById("openNav").style.display = "block";
  }
  
  function menuOpen() {
    document.getElementById("main").style.marginLeft = "215px";
    document.getElementById("main").style.setProperty('width', 'calc(100% - 215px)');
    document.getElementById("menu").style.display = "block";
    document.getElementById("closeNav").style.display = "block";
    document.getElementById("openNav").style.display = "none";
  }

//--팝업 띄우기
  function openPopupEx(url, gubun) {
  	
    var url = url;
    var gubun = gubun;
    var popupWidth = 950;;
    var popupHeight = 790;
    
    if ( gubun == "menu") {
           popupHeight  = 750;  	
    } 
    
    window.screen.width
    window.screen.height
  
    var popupX = (window.screen.width / 2) - (popupWidth / 2);
    var popupY= (window.screen.height / 2) - (popupHeight / 2);
  
    //window.open('../popup.html', '', 'status=no, height=' + popupHeight  + ', width=' + popupWidth  + ', left='+ popupX + ', top='+ popupY);
    window.open(url, '', 'status=no, height=' + popupHeight  + ', width=' + popupWidth  + ', left='+ popupX + ', top='+ popupY);
  
    }

//--tr highlight
    function fnTrClick(e) {
       
        $(e).parent().find(".on").removeClass("on")
        $(e).addClass("on");
    
    }

// toggle 조회 조건 show/hide
$("#toggle").on('click', function(){
    let searchDiv = $(this).parent().parent();
    if ( searchDiv.attr("class") == "search" ){
        searchDiv.removeClass("search")
        searchDiv.attr("id", "search")
        
        searchDiv.children('.innerwrap').hide();
        searchDiv.children('.btn_search').hide();
        
        // $(".innerwrap").hide();
        // $(".btn_search").hide();
    }
    else{
        searchDiv.attr("id", "")
        searchDiv.addClass("search")
        
        searchDiv.children('.innerwrap').show();
        searchDiv.children('.btn_search').show();

        //$(".innerwrap").show();
        //$(".btn_search").show();
    }
});


// toggle 조회 조건 show/hide
$("#toggle_pop").on('click', function(){
    if ( $(this).prop("checked")){
        $(".listbox, .selected").show();
    }else{
        $(".listbox, .selected").hide();
    }
});