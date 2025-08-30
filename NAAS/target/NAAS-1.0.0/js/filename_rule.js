var pathRules = {
  baseImgPath: $('#imgPath').val(),  // 기본 이미지 경로 (서버에서 가져온 값)

  // 파일 경로를 구성하는 규칙
  getImagePath: function(depth1, depth2, range, leftmenuLabel, dateSelector) {
      return this.baseImgPath + depth1 + "/" + depth2 + "/" + range + "/" + leftmenuLabel + "/" + dateSelector + "/";
  },

  getImageFile: function(depth1, depth2, range, leftmenuLabel, dateSelector, time){
      return depth1 + "_" + depth2 + "_" + range + "_" + leftmenuLabel + "_" + dateSelector + "_" + time + ".png";
  },

  // getImagePath와 getImageFile을 합쳐서 전체 경로를 반환하는 함수
  getTotalImagePath: function(depth1, depth2, range, leftmenuLabel, dateSelector, time){
      return this.getImagePath(depth1, depth2, range, leftmenuLabel, dateSelector, time) + this.getImageFile(depth1, depth2, range, leftmenuLabel, dateSelector, time);
  },

};