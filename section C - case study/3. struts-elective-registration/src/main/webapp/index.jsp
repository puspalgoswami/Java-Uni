<%@ page contentType="text/html;charset=UTF-8" %>
  <%@ taglib uri="http://struts.apache.org/tags-html" prefix="html" %>
    <!DOCTYPE html>
    <html>

    <head>
      <title>Elective Registration</title>
      <style>
        body {
          font-family: Arial, sans-serif;
          background: #f3f5f8;
          margin: 0;
          padding: 40px
        }

        .card {
          max-width: 520px;
          margin: auto;
          background: white;
          padding: 28px;
          border-radius: 12px;
          box-shadow: 0 5px 24px #0001
        }

        label {
          display: block;
          margin-top: 16px;
          font-weight: bold
        }

        input {
          width: 100%;
          box-sizing: border-box;
          padding: 11px;
          margin-top: 7px;
          border: 1px solid #ccd2dc;
          border-radius: 6px
        }

        button {
          margin-top: 22px;
          padding: 11px 18px;
          background: #174ea6;
          color: white;
          border: 0;
          border-radius: 6px;
          cursor: pointer
        }

        .errors {
          color: #b42318;
          margin-top: 6px
        }

        .hint {
          color: #667085;
          font-size: 14px
        }
      </style>
    </head>

    <body>
      <div class="card">
        <h2>Elective Course Registration</h2>
        <p class="hint">Enter your details to register.</p>
        <html:errors />
        <html:form action="/register.do" method="post">
          <label for="studentName">Student name</label>
          <html:text property="studentName" styleId="studentName" />
          <div class="errors">
            <html:errors property="studentName" />
          </div>
          <label for="email">Email address</label>
          <html:text property="email" styleId="email" />
          <div class="errors">
            <html:errors property="email" />
          </div>
          <button type="submit">Submit registration</button>
        </html:form>
      </div>
    </body>

    </html>