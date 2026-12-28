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
</body>
</html>







