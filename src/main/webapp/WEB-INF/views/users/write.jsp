<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<link href="/css/common.css" rel="stylesheet" />

<style>
   td {
      text-align: center;      
   }
   td:nth-of-type(1) {  
      width:200px;  
      background-color: #888;
      color: white;
   }
   tr:last-of-type > td { background-color: #fff;  }
   
   input { width : 100%; }
   input[type=submit] { width : 100px; }
   
   .tduserid {
      text-align : left;
      input[type="text"] {
         width :  300px;
      }
      input[type="button"] {
         width :  100px;
      }
   } 
   

</style>

</head>
<body>
  <main>
    <h2>사용자 추가</h2>
    <form  action="/Users/Write" method="POST" >
      <table>
        <tr>
          <td>사용자 아이디</td>
          <td class="tduserid">
            <input type="text" name="userid" value="sky" />
            <input type="button" value="중복확인" id="dupIdCheck" />
          </td>
        </tr>
        <tr>
          <td>비밀번호</td>
          <td><input type="password" name="passwd" id="pwd1" value="1234"/></td>
        </tr>
        <tr>
          <td>비밀번호 확인</td>
          <td><input type="password"  id="pwd2" value="1234" /></td>
        </tr>
        <tr>
          <td>이름</td>
          <td><input type="text" name="username" value="스카이" /></td>
        </tr>
        <tr>
          <td>이메일</td>
          <td><input type="email" name="email" value="sky@green.com"/></td>
        </tr>
        <tr>
          <td>포인트</td>
          <td>1000</td>
        </tr>
        <tr>
          <td>가입일</td>
          <td><span id="regdate"></span></td>
        </tr>
        <tr>
          <td colspan="2">
             <input type="submit" value="등록" />
          </td>          
        </tr>
    
      </table>  
    </form>
  </main>
  
  <script>
    // 날짜롤 조회 출력 - 페이지가 시작될때
    const  regdateEl    =  document.querySelector('#regdate')
    regdateEl.innerHTML =  (new Date()).toLocaleString(); 
    
    // client validation
    // 아이디가 없는가
    // 비밀번호1이 없는가
    // 비밀번호2이 없는가
    // 비밀번호가 일치해야 db에 저장가능
    // 이름이 없는가?
    // - form action 이 발생할때( submit 이벤트가 발생될때) 
    const   formEl      =  document.querySelector('form')
    formEl.addEventListener('submit', function(e) {
    	const  pwd1El  =  document.querySelector('#pwd1')
    	const  pwd2El  =  document.querySelector('#pwd2')
    	if(  pwd1El.value.trim() != pwd2El.value.trim() ) {
    		e.preventDefault()
    		alert('비밀번호가 일치하지 않습니다')
    	}
    })
  
  </script>
  
</body>
</html>







