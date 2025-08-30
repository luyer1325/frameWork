
$(function(){
	initLoadingImg();

	/*
	// show, hide 이벤트 발생
	$.each(['show', 'hide'], function (i, ev) { 
		var el = $.fn[ev]; 
		$.fn[ev] = function () { 
			this.trigger(ev); 
			return el.apply(this, arguments); 
		}; 
	});
	*/
	
});

// 로그 아웃
function fnLogoutClick() {
	if ( confirm("로그아웃 하시겠습니까?")){
		$("#logoutAskOne").submit();
	}
}; 



function isEmpty(obj) {
	if (typeof obj == "undefined" || obj == null || obj == "") return true;
	else return false;
}

function isNull(obj){
  if(typeof obj != "undefined"
    && obj.trim() != ""){
    return false;
  }
  return true;
}

// 숫자이면 
function isNumber(obj){
	var check = /^[0-9]+$/; 
	if (check.test(obj)) {
	    return true;
	}
	return false;
}

//특수 문자가 있나 없나 체크
function isSpecial(obj) {
	var check = /[`~!@#$%^&*|\\\'\";:\/(){}\[\].,=+<>?]/gi;
	if(check.test(obj)) {
		return true;
	} 
	return false;
}

var CookieUtil = {
		//쿠키 저장
		setCookie: function(name, value, expiredays){
			var todayDate = new Date();
		    todayDate.setDate( todayDate.getDate() + expiredays );
		    document.cookie = name + "=" + escape( value ) + "; path=/; expires=" + todayDate.toGMTString() + ";";
		},
		//쿠키를 가져온다.
		getCookie: function(name){
			var nameOfCookie = name + "=";
			var x = 0;
			while(x <= document.cookie.length){
				var y = (x+nameOfCookie.length);
				if(document.cookie.substring(x,y) == nameOfCookie) {
					if((endOfCookie=document.cookie.indexOf(";", y)) == -1)
						endOfCookie = document.cookie.length;
					return unescape( document.cookie.substring(y, endOfCookie));
				}
				x = document.cookie.indexOf(" ", x) + 1;
				if(x == 0)
					break;
			}
			return "";
		}

		
}

// aside display
function sideMenu(){
	
	if ( $("aside").is(":visible") ){
		$("aside").hide();
		$("main").css("left", "0px");
		$("main").css("width", "100%");
		$("#sideTabBtn").css("background", "url(/datahub/images/btn_LNBopen.png) no-repeat");
	}
	else{
		$("aside").show();
		$("main").css("left", "200px");
		$("main").css("width", "calc(100% - 200px)");
		$("#sideTabBtn").css("background", "url(/datahub/images/btn_LNBclose.png) no-repeat");
	}
	
}


function valueDisplay(val){
	if (isEmpty(val)) return "";
	return val;
}


function windowPopUp(url, popupWidth, popupHeight){

	if ( isEmpty(popupWidth) ){
		popupWidth = 950;
		popupHeight = 740;
	}

	//let popupWidth = 950;
	//let popupHeight = 740;
	
	let popupX = Math.ceil(( window.screen.width - popupWidth )/2);
	let popupY = Math.ceil(( window.screen.height - popupHeight )/2); 
	
	
	window.open(url, "_blank",  "width="+popupWidth+"px,height="+popupHeight+"px,top="+popupY+", left="+popupX+"menubar=no,toolbar=no,location=no,scrollbars=no,resizable=no,status=no");

} 



function unescapeHtml(str) {

	if (str == null || str === undefined) {
		return "";
	}
	return (str+"")
		.replace(/&amp;/g, '&')
		.replace(/&lt;/g, '<')
		.replace(/&gt;/g, '>')
		.replace(/&quot;/g, '"')
		.replace(/&#034;/g, '"')
		.replace(/&#34;/g, '"')
		.replace(/&#035;/g, '#')
		.replace(/&#35;/g, '#')
		.replace(/&#039;/g, "'")
		.replace(/&#39;/g, "'");

}

// 임시암호를 만들어 준다.
function newUserPwd(){
	
	var newPassword = "";
	var randomValue ="0123456789!@#$%abcdefghijklmnopqrstuvwxyz";
	var boolPwd = true;
	while(boolPwd){
		for(i=1; i<=8; i++){
			randomPoint = Math.round(Math.random()*randomValue.length+1);
			Pwdchar = randomValue.charAt(randomPoint);
			if(i == 1){
				newPassword = Pwdchar;
			}
			else{
				newPassword += Pwdchar;
			}
		}

		var chk_num = newPassword.search(/[0-9]/g); 
		var chk_eng = newPassword.search(/[a-zA-Z]/ig);
		var chk_spc = newPassword.search(/[!@#$%]/ig);
		
		if(chk_num >= 0 && chk_eng >= 0 && chk_spc >= 0 ){ 
			boolPwd = false;	// 영문자/숫자/특수문자 모두 존재할때
		}
	} 
	
	return newPassword;
}

// json 형태로 변경 및 파싱
// 원본 : '{cmmnLgcCd=000022, cmmnSmcCd=000022, cmmnCdLgcNm=대응활동구분코드}'
// 출력 : '{"cmmnLgcCd":"000022", "cmmnSmcCd":"000022", "cmmnCdLgcNm":"대응활동구분코드"}'
function strToJson(str){
	var row = "";
	row = str.replace(/{/gi, '{"');
	row = row.replace(/}/gi, '"}');
	row = row.replace(/=/gi, '":"');
	row = row.replace(/, /gi, '","');
	return row;
}

/**
 * 랜던 생성함수
 * @param min
 * @param max
 * @returns
 */
function getRand(min, max) {
  if (min >= max) return false;
  return ~~(Math.random() * (max - min + 1)) + min;
}

/**
 * 날짜를 yyyy-mm-dd 형태로 리턴
 * @param date
 * @returns yyyy-mm-dd
 */
function getFormatDate(date){
    var year = date.getFullYear();              //yyyy
    var month = (1 + date.getMonth());          //M
    month = month >= 10 ? month : '0' + month;  //month 두자리로 저장
    var day = date.getDate();                   //d
    day = day >= 10 ? day : '0' + day;          //day 두자리로 저장
    return  year + '-' + month + '-' + day;
}

/**
 * 등록 가능한 파일이면 true, 아니면 false 
 * @param string
 * @returns boolean
 */
function isExt(fileName){
	var retVal = true;
	var ext = fileName.split('.').pop().toLowerCase();
	if($.inArray(ext, ['gif','png','jpg','jpeg','doc','docx','xls','xlsx','ppt', 'pptx','hwp','pdf','zip']) == -1) {
		// alert('등록 할수 없는 파일입니다.'); 
		retVal = false;
	}
	return retVal;
}

//로딩바 초기화
function initLoadingImg(){
	$('body').append('<div class="loading_wrap" style="display:none;"><div class="loading dot" style="z-index:99;"><div></div><div></div><div></div><div></div><div></div><div></div><div></div><div></div></div></div>');
}

//로딩바 show
function loadingImgShow(){
	$('.loading_wrap').show();
}

//로딩바 hide
function loadingImgHide(){
	$('.loading_wrap').hide();
}

function closeDiv(obj){
	$("#"+obj).hide();
}

// alert 대신 사용.(단일 내용)
function alertBox(msg){
	$("#alertBoxDiv #alertMsg").html(msg);
	$("#alertBoxDiv").show();
}

// alert 대신 사용.(멀티 내용)
function alertMultiBox(msg1, msg2){
	let alertMsg = $("#errorBoxDiv #alertMsg");
	let multiMsg = $("#errorBoxDiv #alertMultiMsg");
	
	alertMsg.html(msg1);
	
	if ( isEmpty(msg2) ){
		multiMsg.html("");
	}
	else {
		let msgs = []; 
		if ( msg2.indexOf('|') > -1 ){
			msgs = msg2.split('|');
		}
		else{
			msgs[0] = msg2;
		}
		
		multiMsg.html("");
		msgs.forEach( function(msg){
			multiMsg.append('<li class="txt">'+msg+'</li>');
		});
	}
	
	$("#errorBoxDiv").show();
}

//========================
// 사용하지 마시요.(오작동)
//========================
// 콜백함수 있을 때
// MsgBox.Alert("Alert Message!", function() {MsgBox.Alert("OK");});
// MsgBox.Confirm("Alert Message!", function() {MsgBox.Alert("OK");}, function() {MsgBox.Alert("CANCEL");});
// 콜백함수 없을 때
// MsgBox.Alert("Alert Message!");
let MsgBox = {
	    /* Alert */
	    Alert: function(msg, okhandler) {
	        new Promise((resolve, reject) => {
	            $("#confirmBoxDiv").hide();
	            $("#alertBoxDiv #alert_ok").unbind();
	            $("#alertBoxDiv #alertMsg").html(msg);
	            $('#alertBoxDiv').show();

			$("#alertBoxDiv #alert_ok").on("click", function() {
				$("#alertBoxDiv").hide();
	            });

	            $("#alertBoxDiv").on("hide", function(e) {
				console.log('1113')
	                e.stopPropagation();
	                if(okhandler != null) resolve();
	                else reject();
	            });
	        }).then(okhandler).catch(function() {});
	    },

	    /* Confirm */
	    Confirm: function(msg, yeshandler, nohandler) {
	        new Promise((resolve, reject) => {
	            var flag = false;
	            $("#alertBoxDiv").hide();
	            $("#confirmBoxDiv #confirm_yes").unbind();
	            $("#confirmBoxDiv #confirm_no").unbind();
	            $("#confirmBoxDiv #confirmMsg").html(msg);
			$("#confirmBoxDiv").show();

			$('#confirmBoxDiv').on("keypress", function (e) {
	                var keycode = (e.keyCode ? e.keyCode : e.which);
	                if(keycode == '13') {
	                    flag = true;
					$("#confirmBoxDiv").hide();
	                }
	            });

			$("#confirmBoxDiv #confirm_yes").on("click", function() {
	                flag = true;
				$("#confirmBoxDiv").hide();
	            });
			$("#confirmBoxDiv #confirm_no").on("click", function() {
	                flag = false;
				$("#confirmBoxDiv").hide();
	            });

	            $("#confirmBoxDiv").on("hide", function(e) {
				console.log("222222222222_hide");
	                e.stopPropagation();
	                if(yeshandler != null && flag == true) resolve(1); 
	                else if(nohandler != null && flag == false) resolve(2);
	                else reject();
	            });

	        }).then(function(value) {
	            if(value == 1)      yeshandler();
	            else if(value == 2) nohandler();
	        }).catch(function() {});
	    },
	}
