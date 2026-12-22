function checkCookie() {
  let username = getCookie("username");
  if (username != "") {
    alert("Добре дошъл отново, " + username);
  } else {
    username = prompt("Моля, въведете вашето име:", "");
    if (username != "" && username != null) {
      setCookie("username", username, 365);
    }
  }
}