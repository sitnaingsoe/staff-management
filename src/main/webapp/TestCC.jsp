<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.util.*"%>
<%@ page import="model.Staff"%>
<%@ page import="model.AdminDAOAsscess"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
         <script>
        var staffList = [];
        <%
            List<Staff> stalist1 = new AdminDAOAsscess().ListStaff();
            for (Staff ss : stalist1) {
        %>
        var staff<%= ss.getSid() %> = {
            ID: <%= ss.getSid() %>,
            Name: "<%=ss.getSname() %>",
            Email: "<%=ss.getEmail() %>",
            DateOfBirth: "<%=ss.getDob() %>",
            Address: "<%=ss.getAddress() %>",
            Phone: "<%=ss.getPhone() %>",
            Gender: "<%=ss.getGender() %>",
            Status: "<%=ss.getStatus() %>",
            Religion: "<%=ss.getReligion() %>",
            Department: "<%=ss.getDeptname() %>",
            Salary: <%=ss.getSalary() %>,
            DateHired: "<%=ss.getDatehired() %>",
            Experience: "<%=ss.getExperience() %>"
        };
        staffList.push(staff<%= ss.getSid() %>);
        <%
            }
        %>
       
        const TabelTag=	document.getElementById("sf-tb");
        const searchInputTag = document.getElementById("searchInput");
        
        let filterProduct=[];
        
        searchInputTag.addEventListener("keyup", (event) => {
            TabelTag.innerHTML = ""; // Clear the table body, but keep the header row.

            const searchText = event.target.value.toLowerCase();
            filterProduct = staffList.filter((product) => {
                return product.Name.toLowerCase().includes(searchText);
            });
				console.log(filterProduct)
            const hasProductsToShow = filterProduct.length > 0;

            if (hasProductsToShow) {
                for (let i = 0; i < filterProduct.length; i++) {
                    const row = document.createElement("tr");
                    row.innerHTML = `
                        <td>${filterProduct[i].ID}</td>
                        <td>${filterProduct[i].Name}</td>
                        <td>${filterProduct[i].Email}</td>
                        <td>${filterProduct[i].DateOfBirth}</td>
                        <td>${filterProduct[i].Address}</td>
                        <td>${filterProduct[i].Phone}</td>
                        <td>${filterProduct[i].Gender}</td>
                        <td>${filterProduct[i].Status}</td>
                        <td>${filterProduct[i].Religion}</td>
                        <td>${filterProduct[i].Department}</td>
                        <td>${filterProduct[i].Salary}</td>
                        <td>${filterProduct[i].DateHired}</td>
                        <td>${filterProduct[i].Experience}</td>
                        <td>
                            <a href="updateStaff.jsp?sid=${filterProduct[i].ID}">
                                <i class="fa-solid fa-pen-to-square"></i>
                            </a>&nbsp;
                            <a href="DeleteStaff.jsp?sid=${filterProduct[i].ID}">
                                <i class="fa-solid fa-trash-can"></i>
                            </a>
                        </td>
                    `;
                    TabelTag.appendChild(row);
                }
            }
        });

        
        </script>
        </body></html>